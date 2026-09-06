%ERWTHMA A

%Fortwnw to arxeio seeds_dataset gia na diavasei ta dedomena.
Data = load ('seeds_dataset.txt');

% To anathetw sthn metavlhth X gia na mhn mperdeytw me ta diaforetika
% onomata sta synola.
X = Data; 

D = pdist(X);
Z = squareform(D);
D1 =pdist(X, 'cosine');
Z1 = squareform(D1);

HeatMap(Z,'Colormap',redgreencmap);
HeatMap(Z1,'Colormap',redgreencmap);

% clust = kmeans(X,2);
% silhouette(X,clust,'Euclidean');
% 
% N = normalize(X);
% clust = kmeans(N,2);
% silhouette(N,clust,'cosine');

clust = kmeans(X,3);
ri =rand_index(clust,X);
