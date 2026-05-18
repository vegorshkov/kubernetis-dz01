# kubernetis-dz01
«Kubernetes. Причины появления. Команда kubectl»

# Домашнее задание к занятию «Kubernetes. Причины появления. Команда kubectl»

### Цель задания

Для экспериментов и валидации ваших решений вам нужно подготовить тестовую среду для работы с Kubernetes. Оптимальное решение — развернуть на рабочей машине или на отдельной виртуальной машине MicroK8S.

------

### Чеклист готовности к домашнему заданию

1. Личный компьютер с ОС Linux или MacOS 

или

2. ВМ c ОС Linux в облаке либо ВМ на локальной машине для установки MicroK8S  

------

### Инструкция к заданию

1. Установка MicroK8S:
    - sudo apt update,
![alt text](image.png)
![alt text](image-1.png)

    - sudo apt install snapd,
![alt text](image-2.png)
    
    - sudo snap install microk8s --classic,
![alt text](image-3.png)
    
    - добавить локального пользователя в группу `sudo usermod -a -G microk8s $USER`,
```
vgorshkov@gid-000455:~/STUDENT1/kubernetis$ id
uid=1000(vgorshkov) gid=1000(vgorshkov) группы=1000(vgorshkov),4(adm),24(cdrom),27(sudo),30(dip),46(plugdev),100(users),114(lpadmin),984(docker),1001(microk8s)
```
    
    - изменить права на папку с конфигурацией `sudo chown -f -R $USER ~/.kube`.

```
vgorshkov@gid-000455:~/STUDENT1/kubernetis$ ls -la ~/.kube
итого 32
drwxrwxr-x  2 vgorshkov vgorshkov 4096 мая  5 08:26  .
drwxr-x--- 33 vgorshkov vgorshkov 4096 мая  7 19:14  ..

```

2. Полезные команды:
    - проверить статус `microk8s status --wait-ready`;
    ![alt text](image-4.png)
    - подключиться к microK8s и получить информацию можно через команду `microk8s command`, например, `microk8s kubectl get nodes`;
    ![alt text](image-5.png)
    - включить addon можно через команду `microk8s enable`;
    
    - список addon `microk8s status`;
    - вывод конфигурации `microk8s config`;
    - проброс порта для подключения локально `microk8s kubectl port-forward -n kube-system service/kubernetes-dashboard 10443:443`.

![alt text](image-6.png)

3. Настройка внешнего подключения:
    - отредактировать файл /var/snap/microk8s/current/certs/csr.conf.template
    ```shell
    # [ alt_names ]
    # Add
    # IP.4 = 123.45.67.89
    ```
    - обновить сертификаты `sudo microk8s refresh-certs --cert front-proxy-client.crt`.

![alt text](image-7.png)

Обновили сертификаты и публикацию.
![alt text](image-8.png)

Получаем токен:
```
microk8s kubectl describe secret -n kube-system microk8s-dashboard-token | grep 'token:' | awk '{print $2}'
```


4. Установка kubectl:
    - curl -LO https://storage.googleapis.com/kubernetes-release/release/`curl -s https://storage.googleapis.com/kubernetes-release/release/stable.txt`/bin/linux/amd64/kubectl;
    - chmod +x ./kubectl;
![alt text](image-9.png)

    - sudo mv ./kubectl /usr/local/bin/kubectl;
    - настройка автодополнения в текущую сессию `bash source <(kubectl completion bash)`;
    - добавление автодополнения в командную оболочку bash `echo "source <(kubectl completion bash)" >> ~/.bashrc`.

![alt text](image-10.png)

------

### Инструменты и дополнительные материалы, которые пригодятся для выполнения задания

1. [Инструкция](https://microk8s.io/docs/getting-started) по установке MicroK8S.
2. [Инструкция](https://kubernetes.io/ru/docs/reference/kubectl/cheatsheet/#bash) по установке автодополнения **kubectl**.
3. [Шпаргалка](https://kubernetes.io/ru/docs/reference/kubectl/cheatsheet/) по **kubectl**.

------

### Задание 1. Установка MicroK8S

1. Установить MicroK8S на локальную машину или на удалённую виртуальную машину.
2. Установить dashboard.
3. Сгенерировать сертификат для подключения к внешнему ip-адресу.

![alt text](image-11.png)

Trableshuting  не поднялся pod kong исправляю
![alt text](image-12.png)

Смотрю описание пода конга
![alt text](image-13.png)
![alt text](image-14.png)
![alt text](image-15.png)
![alt text](image-16.png)
![alt text](image-17.png)

Проблемма была в зависшем поде, после удаления, он автоматически пересоздался и запустился сам автоматически.
![alt text](image-18.png)

Включаем форвард портов с 10443 на 443 внутрь контейнера
![alt text](image-19.png)

Заработало
![alt text](image-20.png)

Берем токен
![alt text](image-21.png)

![alt text](image-22.png)

------

### Задание 2. Установка и настройка локального kubectl
1. Установить на локальную машину kubectl.
![alt text](image-23.png)
![alt text](image-24.png)

2. Настроить локально подключение к кластеру.
![alt text](image-26.png)

3. Подключиться к дашборду с помощью port-forward.
![alt text](image-25.png)

![alt text](image-27.png)

![alt text](image-28.png)

![alt text](image-29.png)

![alt text](image-30.png)

