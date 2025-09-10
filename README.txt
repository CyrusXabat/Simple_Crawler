
Make it executable: 


chmod +x simple_crawler.sh



#Use 

./simple_crawler.sh https://example.com




## Notes:

This only crawls one level deep (the links from the first page).

It only visits absolute URLs (http/https).

It skips JS-generated links and doesn't follow robots.txt.

To go deeper (multi-level crawling), you'll need to add recursion or use a queue mechanism.