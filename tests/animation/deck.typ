#import "../../lib.typ": alert, content-block, pause

== Pause in a block

#content-block(title: [Block Title])[Before the pause. #pause After the pause.]

Text after the block.

== Pause in an alert in a block

#content-block[Text with #alert[an alert #pause that continues].]
