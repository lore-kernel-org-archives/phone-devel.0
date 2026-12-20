Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797746789;
	b=eCs/ooqinte9JkVBz/rkwRk3Cv9XS5uMN1ka+/ThX6sLRfrC9sbhRh97XSAaT45Lrpp2
	 4t6eTRqsUuYt7hWrpalUyUAJKoabS+Aa03rKeBAGYRAd67R9BVFAiHcnM1MteMoD9Abac
	 y9GH8W3iWdy/ZUlzAOw/I7bWxnB//aajthEBYMmnK9QbIa0EL0A9L/DYdVos0qYiuC/IJ
	 nCGrUa6vzpmo3yHmqoH0Z3Gu20JR3FRGA8YiET3MALcpLhsF2AdZ51RBSWzraMj2K9rcF
	 NQ8O9B1mJY3PEh6wXIUHvKa255QqjK9YzhZxRtr3YIZqvWipM+33+Dtk3nb22yM1Phw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zlHCNQNi6Ey7OHZP2fLL3rEHVq7JF+Mz25P/PSyq9zc=;
	b=s8zbrZJT7S2K2mIFYtmtl8CuAZndu5qIrlgMeMg2ToYfWZccJ26Us25PwmJKe7T5cc+V
	 IFB715pCgwLCH+ZB+HGwuYrOGYYS3iWHhUJ5mrWIRIWwPuyDWDoP0D+p3LQ31DHCGcvzJ
	 G1H1ODg9V96B/lR4Wn0T9Hn2PkB3a/td5fbQY45EHcNm+CTuUUcHQ1HFBAx6RpRhE9Hxu
	 rkEcVIyI+vR8D5Gh9wvRqUhX3YdWKFi0XQMATHuVcJds0LwFg2gMCVS4IG/YDPnPgcNue
	 ArIU1oi9mEZv5JwGo9ypPdF1Z6JNRBY+yF/7iUbmQ5tlDWZO1SclJF6RwsHQ3d2ssng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT+6HoZl;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14F0606A325
	for <phone-devel@vger.kernel.org>; Sun, 20 Dec 2026 06:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14F0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT+6HoZl
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2719244f8f.1
        for <phone-devel@vger.kernel.org>; Sat, 19 Dec 2026 22:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797746787; x=1798351587; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zlHCNQNi6Ey7OHZP2fLL3rEHVq7JF+Mz25P/PSyq9zc=;
        b=uT+6HoZloEvM0IAPEHl1xjBF/I7iXZJWdponYey+mwtnPiHrLn6OORJeIIAjfZBSDf
         fsRb8tbAfMMnmjzcpVih9nE72apgkSO1ZCcgrfDmJMu+BFdq63mgt/WJR0aMXT/eUyYo
         5fISjeks854MVJR2J+9pND3APnRefcN4F/S8baCkyQvFsRaGicdbWp3x00kxg150rgwR
         xzjussOCMdp1mMKvODuSoZk1/1dYslEEY8c6qPKqZkOCjpI9OM2ex0kBsMmC06htvqAz
         1KwoMQkj+ztg9/lzUTUsiF+UvIuLbg/5Wvx1902jDEt1WEEKqNi5FkJD+3tTvB7A6q2X
         eohQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797746787; x=1798351587;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zlHCNQNi6Ey7OHZP2fLL3rEHVq7JF+Mz25P/PSyq9zc=;
        b=CPRHQW2KfeMDPxVCuw1o9kMkUk8z0VsC2AZbfYp9XymtoktOz25FAKxcDil0qfdYtJ
         pKfkkFTUAFXJNfZOgad/Lztu4j2Oj7z/zOcET43CTyttITYR5xXisD50LSqyHpMT4XF5
         tTNcmpFhITLhP3V1Epc9JMljEVsgpKR9oXTF6O3DcDjcoI6PFpD8vRxhyr2QRb17v1RT
         FlxUQ37JM5OCUDpClERGmIYKl6fERi6lgXsrtPAiTAEvbLhG+9hXhv7M5ya99wE/P/P8
         gccoXVW6PMQWRGFizbNxk3NJBVHA+eTjl41FfKbbOAbSpPfXH02YBMpbJGqv5OuKms8e
         q2cA==
X-Forwarded-Encrypted: i=1; AL+hErHva9nkvBE3P1MyzjgYrG7HMt7E+FKAqaMK3KMDX7DL98nf7BtK2jZo6qIhetUES3jrNeTxdf6IVYXqBw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlw2DOePa5IR0OBTDqpb3lOuD4JezCI05muyi67reJb9FJXZ5Q
	KiLd4ILruw3Sh66gZJD6AARv6QcG/ARB/icXa1S4O8VwkmjlH9h87c9JOX33K2GD
X-Gm-Gg: AZFdTZcmQJUHXd9c5IYcJjd3A7qMxJmYlF6RJC+yvxeHU6UIvUIxr/t3lvGUdNTRaVD
	gQctltY7H/CkDuZdW+2Xijx2ydtY7AO6aMhqOXqK4Y20tEc+bpItYfCtviOc6/SrhhJuk2kgS6V
	dYsAnlJDJAVNFLOyCOmec/0mqEOCq+v9WzTV9gBjIcvBdhE4CN0h5fP8LH4tuL42g5EM0DGibuT
	vh37kaF9GGvZieLUbSj9OdaP7bOPZHXz9L5+nQTqhVvIp8nkqE2XvEPvFtXQ991/437RyKQBqDn
	0GNDeNijee1XVhWGW+EL5+KBmtbFuYZfyHLskBM2NEZIEGYzXz6orcmX4Nkk0xzQvitD11u8uZK
	5s6NADZKYXU0gi6R3G9NGr9jR9bclj14+MOPLyzlx1rcnmk0e9F86cHBUCNxUX8IpHAOMwEJd+F
	L7vPjw+GH3pljehykHmLJiyphswr6zRgmzcK3e8AUdq5SPXevV0c5loueukm8ETMIFE98XuPf6m
	9NomWYBuhWuLGwRAoD/KOZi+fGikgj0uT4XN3ekbvLU/ThdvN0VjyVXBQwx9kb2CRGgL2kZPrcs
	S6yr2A6J+FuJmtNDrDw1I1KARIC7TTYzbWFviP89
X-Received: by 2002:a05:600c:8715:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bdb2552cb6mr61420315e9.17.1797746786591;
        Sat, 19 Dec 2026 22:06:26 -0800 (PST)
Received: from afrika ([41.211.35.200])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm105975775e9.10.2026.12.19.22.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:06:25 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 +0200
From: Sicelo <absicsz@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
	phone-devel <phone-devel@vger.kernel.org>
Subject: Re: Drop POWER_SUPPLY_PROP_AUTHENTIC ?
Message-ID: <aydwWboOljZXcqfs@afrika>
References: <f5a7e1bc-bad8-4c3f-a83e-c11a638834ee@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f5a7e1bc-bad8-4c3f-a83e-c11a638834ee@ixit.cz>

Hi David

On Sun, Dec 20, 2026 at 02:16:22AM +0100, David Heidelberg wrote:
> I noticed that POWER_SUPPLY_PROP_AUTHENTIC, which was introduced in 2012,
> appears to be completely unused. UPower doesn't read it either.

There are a lot of other in-use properties that UPower does not read,
or that it interprets in its own way. In addition, not everyone uses
UPower, while kernel is meant to be neutral. So there is no need to
drop any properties due to limitations imposed by UPower.

> I have a use case where I need to report that a battery is non-authentic,
> but I'm not sure whether this property is the right way to do it.
> 
> We have various components, such as displays, panels, batteries, etc., that
> can be non-authentic. It would be useful to expose this information to
> userspace.
> 
> What do you think? Is this something we should support, and would
> POWER_SUPPLY_PROP_AUTHENTIC be the right approach?

That is exactly the purpose of this property. So if the hardware is able
to report that the battery is non-authentic, you should absolutely have
the driver report this.

You will, of course, also need to add support for the 'new' property in
UPower if you need to consume it from that.

Regards
Sicelo
