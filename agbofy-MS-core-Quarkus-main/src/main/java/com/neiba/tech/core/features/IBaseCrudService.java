package com.neiba.tech.core.features;

import java.util.List;

/**
 * @param <T>
 * @author NEIBA KOUAKOU guyaristide@gmail.com
 */
public interface IBaseCrudService<T> {
    T getOne(String id);

    List<T> getAllActive(String filter, int limit, int page);

    List<T> getAll(String filter, int limit, int page);

    void deleteOne(String id);

    void deleteAll(String[] ids);

    String createOne(T entry);

    T updateOne(T entry);
}
