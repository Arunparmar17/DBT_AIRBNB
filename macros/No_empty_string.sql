{% macro no_empty_string(model) %}
    {% for col in adapter.get_columns_in_relation(model) %}
        {%- if col.is_string() -%}
            {{ col.name }} is not null AND {{ col.name }} != '' and  
        {% endif -%}
    {%- endfor -%}
    TRUE
{% endmacro %}

-- #dbt show  --inline "select * from {{ ref('dim_listings_cleansed')}} where {{ no_empty_string(ref('dim_listings_cleansed')) }}"   