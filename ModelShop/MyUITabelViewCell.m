//
//  MyUITabelViewCell.m
//  UI_UITableView
//
//  Created by Powen Ko on 3/2/14.
//  Copyright (c) 2014 powenko. All rights reserved.
//

#import "MyUITabelViewCell.h"

@implementation MyUITabelViewCell

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        // Initialization code
    }
    return self;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated
{
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
