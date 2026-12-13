-- Unfinished Parts

-- Tesla is investigating production bottlenecks and they need your help to extract the relevant data. Write a query to determine which parts have begun the assembly process but are not yet finished.

-- Teslanın üretiminde hangi parçaların montaj sürecine başladığını ancak bitmediğini bulan basit bir sorgu istenilmektedir. Tamamlanmamış parçanın 'finish_date' bilgisi bulunmamaktadır. Buna göre bir sorgu istenilmektedir. 

SELECT
  part,
  assembly_step
FROM parts_assembly
WHERE finish_date IS NULL;

-- İstenilen örnek çıktıda sadece part ve assembly_step adımı bulunmaktadır. Soruda söylendiği üzere bitiş tarihi (finish_date) olmayan satırlar istenilmektedir. Where ile filtreleme uygulanmaktadır. 
