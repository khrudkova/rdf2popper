import os
import re


def _prolog_atom(value):
    if re.fullmatch(r'[a-z]\w*', value):
        return value

    escaped = value.replace('\\', '\\\\').replace("'", "''")
    return f"'{escaped}'"


def rdf2popper(file_name, head_pred_name='', negative_predicate='', mode='popper', output_directory='output', output_prefix = 'rdf2popper',
               universal_predicate_1='has_property', unary_exs_values=None):
    """
    Method for converting N-Triples to Popper Prolog files.
    :param mode: select mode (ILP system) to format the output files; popper (default), aleph, general (puts everything to one .pl file)
    :param file_name: name of N-Triples file without .nt extension
    :param head_pred_name: name of head predicate (predicate symbol of positive examples)
    :param negative_predicate: predicate symbol of negative examples
    :param output_directory: name of output directory
    :param output_prefix: name of prefix appended to output for particular dataset directory
    :param universal_predicate_1: predicate symbol name for unary atoms
    :param unary_exs_values: list of true/false values for unary examples recognition
    :return: folder containing three Prolog files - BK, exs, bias
    """
    input_file = f'{file_name}.nt'

    if mode not in ['popper', 'aleph', 'general']:
        raise ValueError('Mode must be one of popper, aleph, general.')

    dataset_name = os.path.basename(file_name)
    task_directory = os.path.join(output_directory, f'{output_prefix}_{dataset_name}')

    if mode == 'popper':
        output_file_bias = os.path.join(task_directory, 'bias.pl')
        output_file_bk = os.path.join(task_directory, 'bk.pl')
        output_file_exs = os.path.join(task_directory, 'exs.pl')

    if mode == 'aleph':
        output_file_bk = os.path.join(task_directory, f'{dataset_name}.b')
        output_file_negative_exs = os.path.join(task_directory, f'{dataset_name}.n')
        output_file_positive_exs = os.path.join(task_directory, f'{dataset_name}.f')

    if mode == 'general':
        output_file_pl = os.path.join(task_directory, f'{dataset_name}_general.pl')

    if not negative_predicate or negative_predicate == head_pred_name:
        negative_predicate = None

    # default values for unary atoms input exs
    if unary_exs_values is None or not isinstance(unary_exs_values, list) or len(unary_exs_values) != 2:
        unary_exs_values = ['true', 'false']

    unary_bk_predicates = {universal_predicate_1, 'rdf:type'}
    triples = []

    with open(input_file, 'r', encoding='utf-8') as f:
        for line in f:
            parts = line.split()
            if not parts or parts[0].startswith('#'):
                continue
            if len(parts) < 4 or parts[3] != '.' or (len(parts) > 4 and not parts[4].startswith('#')):
                raise ValueError(f'Wrong number of values in line "{line}"')
            subj = parts[0][1:-1]
            pred = parts[1][1:-1]
            obj = parts[2]

            is_literal = obj.startswith('"')
            if obj[0] == '<':
                obj = obj[1:-1]
            else:
                pattern = re.compile(r'"(.*)".*')
                match = pattern.match(obj)
                if match:
                    obj = match.group(1)
                else:
                    raise ValueError(f'Invalid object "{obj}"')

            if pred == 'rdf:type':
                if not re.fullmatch(r'[+-]?[0-9]+(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?', subj):
                    subj = _prolog_atom(subj)
                obj = _prolog_atom(obj)

            triples.append((subj, pred, obj, is_literal))

    os.makedirs(task_directory, exist_ok=True)

    if mode != 'general':

        if head_pred_name not in [val[1] for val in triples]:
            raise ValueError(f'Missing head predicate in the {input_file}')

        exs_list = []
        bk_list = []

        for triple in triples:
            if triple[1] == head_pred_name or triple[1] == negative_predicate:
                exs_list.append(triple)
            else:
                bk_list.append(triple)

        # BIAS

        bias_output_list = []

        # A separately encoded negative example denotes a binary task.
        # For a shared predicate, only literal objects can be unary labels.
        unary_examples = all(
            pred != negative_predicate and is_literal and obj in unary_exs_values
            for _, pred, obj, is_literal in exs_list
        )
        head_arity = 1 if unary_examples else 2
        bias_output_list.append(f'head_pred({head_pred_name},{head_arity}).')

        # body_pred
        # GREATER_ARITY_SUFFIX_1 = ['_p1']
        # GREATER_ARITY_SUFFIX_2 = ['_p2']
        # GREATER_ARITY_SUFFIX_3 = ['_p3']
        body_pred_list_1 = []
        body_pred_list_2 = []
        # body_pred_list_3 = []

        if mode == 'popper':
            for triple in bk_list:
                # arity 1
                if triple[1] in unary_bk_predicates:
                    if triple[2] not in body_pred_list_1:
                        body_pred_list_1.append(triple[2])
                        bias_output_list.append(f'body_pred({triple[2]},1).')
                # TODO: everything else goes to arity 2. Other arities must be added.
                # elif triple[1][-3:] input GREATER_ARITY_SUFFIX_1:
                #     if triple[1] not input body_pred_list_3:
                #         body_pred_list_3.append(triple[1])
                #         bias_output_list.append(f'body_pred({triple[1]},1).')
                # elif triple[1][-3:] input GREATER_ARITY_SUFFIX_2:
                #     if triple[1] not input body_pred_list_3:
                #         body_pred_list_3.append(triple[1])
                #         bias_output_list.append(f'body_pred({triple[1]},2).')
                # elif triple[1][-3:] input GREATER_ARITY_SUFFIX_3:
                #     if triple[1] not input body_pred_list_3:
                #         body_pred_list_3.append(triple[1])
                #         bias_output_list.append(f'body_pred({triple[1]},2).')
                else:
                    if triple[1] not in body_pred_list_2:
                        body_pred_list_2.append(triple[1])
                        bias_output_list.append(f'body_pred({triple[1]},2).')

            with open(output_file_bias, 'w', encoding='utf-8') as f:
                f.write('\n'.join(bias_output_list))

        # BK

        bk_output_list = []
        # greater_arity_helper_1 = {}
        # greater_arity_helper_2 = {}
        # greater_arity_helper_3 = {}

        for triple in bk_list:
            if triple[1] in unary_bk_predicates:
                bk_output_list.append(f'{triple[2]}({triple[0]}).')
            else:
                s = triple[0].replace(':', '_').replace('/', '_').replace('(', '_').replace('.', '_').replace(',', '_').replace(')', '_')
                bk_output_list.append(f'{triple[1]}({s},{triple[2]}).')

        # TODO: arity > 2

        if mode == 'popper':
            with open(output_file_bk, 'w', encoding='utf-8') as f:
                f.write(':-style_check(-discontiguous).\n')
                f.write('\n'.join(bk_output_list))

        if mode == 'aleph':
            with open(output_file_bk, 'w', encoding='utf-8') as f:
                f.write('\n'.join(bk_output_list))
        # EXS

        exs_output_list_pos = []
        exs_output_list_neg = []

        for subj, pred, obj, _ in exs_list:
            if unary_examples:
                atom = f'{head_pred_name}({subj})'
                is_negative = obj != unary_exs_values[0]
            else:
                atom = f'{head_pred_name}({subj},{obj})'
                is_negative = pred == negative_predicate

            if is_negative:
                exs_output_list_neg.append(atom)
            else:
                exs_output_list_pos.append(atom)

        if mode == 'popper':
            with open(output_file_exs, 'w', encoding='utf-8') as f:
                for line in exs_output_list_pos:
                    f.write(f'pos({line}).\n')
                for line in exs_output_list_neg:
                    f.write(f'neg({line}).\n')

        if mode == 'aleph':
            with open(output_file_positive_exs, 'w', encoding='utf-8') as f:
                for line in exs_output_list_pos:
                    f.write(f'{line}.\n')

            with open(output_file_negative_exs, 'w', encoding='utf-8') as f:
                for line in exs_output_list_neg:
                    f.write(f'{line}.\n')

    if mode == 'general':
        triples_output_list = []

        for subj, pred, obj, _ in triples:
            if pred in unary_bk_predicates:
                triples_output_list.append(f'{obj}({subj}).')
            else:
                s = subj.replace(':', '_').replace('/', '_').replace('(', '_').replace('.', '_').replace(',', '_').replace(')', '_')
                triples_output_list.append(f'{pred}({s},{obj}).')

        with open(output_file_pl, 'w', encoding='utf-8') as f:
            f.write('\n'.join(triples_output_list))
