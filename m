Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017020;
	b=xiImff22BBIO3QYkAdrHduBRubRlb2XXrgTovfA2FeqvBtTGDJ2A6gUMqVd57b/FEkRx
	 AQ72tHT0egsFmi1HHbAhB6X2UZN/IX30Y2hZYluuvpM3rUMH5+jSFygoWXSEFZ7tUq965
	 tF7KINL6DrC87c+KYb4auwM/1Jbz21eVeL5r/l83l4c+rUf15tCrTzZsz4qHQhhe/f7xg
	 Rpcj7Ui7KiSDJNg22ULS3dWabelVilKwWcwtcsZPhqihlgircAWHAKa+gUssfj5iD6NnO
	 9LD3144EU136UMtyCpisTUYrqTBQVoRldb1hNoDLNl+NLTCA6c6XluZHKfKF8BFuKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xTrIMjgUKmASyyRyIbFGn8cEGFpFVy02DIBJGM4FFBw=;
	b=V1ozcpQxegJiGjDRSpQ//1iGo+236st0zN8YFICzyW65JoFKA2H6UrGcu5Ha8/5fbQfo
	 xlJl1ZyqbPnQM+TAwwBdPX0hbtZYGQi2gzk3PVFx3MmoDmtKMvg0sz/IZt77hjYTrgO7X
	 Ic9NHUjZio87gyr6aTrZJJ3gVztY8hKxj+RfBhbiiAjGrxew8VCD74Gw+XZCzhVscOq9H
	 7ub7wNWNLB5Sc+n0+kAmYbENmRViuD1ApXrAu9909Xf27j8jMoUCOlTo3MGK1xgrCFQtx
	 x405rfMFok79s8EpNwegNY5FfJSdNjYl5/mekPEhJf223PEj/TZY1FiGGFqQXYVeuDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZQr1mN0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0BB606A33C
	for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 09:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0BB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZQr1mN0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so13325525e9.0
        for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 01:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798017018; x=1798621818; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xTrIMjgUKmASyyRyIbFGn8cEGFpFVy02DIBJGM4FFBw=;
        b=oZQr1mN0Z2ZaWxd1SqoBXyvObd/sLqArQlqDnSzrxswDPJ219S4fXNdYyxWvCgi4nk
         XIl6b9KAtFsHU6sqR/K3IyQZJcSzkvhbPvX3L3ORUMYgWNYYo3kw13KRyNuk8kxuTAuz
         uesOYYo4BGtLknRbiHiXj0euiCxnDhOOlTIH51eQCAzOQrZSTNUTMkrOaYVK7+p+T4D0
         m+npPhV/RBrrFPngEgm0IC2knqeBhKn0YqbZJLg3yeubsBGam6RVSCDKyEoEvVbQ0Kb9
         ue22K6fT/8wBL1bGGqr5UeLPS4PEo0aeaPj6Ra5IsKtKphEeBWJOyAYLGIJR5nLmwkzo
         Us/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017018; x=1798621818;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTrIMjgUKmASyyRyIbFGn8cEGFpFVy02DIBJGM4FFBw=;
        b=t1He3Rmt2PRGhd4RIF4QaKBw+Qsz0OrCAG97ysBECGwYHFdbeIG8tdBVM9D3L1LMqQ
         9YNWVdmJDDQLX1rFRewhOJpJ+Owr0PY7urpyZeZpr9kZ26hamQYVoonafnh5FJbsXWaq
         tEo9qPpXo9gG6sr0kKQhKjZroqFdTAUJDT1lFJtoKUtZs0ZfD/pI09wu6P2nz2Z6M+r5
         oGubbJmlk5v/jAO+xhmDLLBDXwHaPU/1Q6BGQl+1vIbi7Svsk8hMOQEgfuJJHkmdpSQy
         PfYNvmVbxTa0nZQo2pVJaJWCcey6CmX7mNUhYycHsA+E817FAJ8fiSFGlfcaiAPDVgTy
         sFtw==
X-Forwarded-Encrypted: i=1; AL+hErEvzUq8AgBVYWukwzsz5cKYQy8TLbtImJiInNMHW7wxh/l2DT+T6BuFg8MutSfdsB/AkSrJi3Fau6zLCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjkymurSAdRPMcyXDdUxWdyzw4M3Z+naIVwkchvywsFEv9eNc4
	Ba2S9YD313hIiOrnXaybx0JFyQsAegQFrUgIO9xx5s+nGu9ewiDjMb1W
X-Gm-Gg: AZFdTZdN5qd0n5TDeR2VazJwnAoMNqkWW1EAL6FIsePXnz+86ppLkqindWKus5JPkMr
	9d5u7xuI7aXhizUIMtx0MjwMMenVru+SmMzR1lfXLffbajX1ZcjItEG7hSFt+Sw9wg+1KhoFaeZ
	l71aaDhQb8bjpIB253oWwEun0tagRTEb/B9u7kOB8bGsfKTz2OL+IFp0OHZZwHzd2ZPIxZr1j5u
	gBFGu+qxxyFHjUAIhEJvTGtN0Gs+9NT8M2WtA3kB8mlPgv4jzc9eZs9TdvLxViD0YTE2iT51JVu
	O6s6P3cSOGJ8KrWcmaqazsEFXyxgshe8K/EOfnHGcWvYENjuTyEhXfONwOlE4ofdnGUmO/3Fq5M
	fvnOhD7TtJ2QY0h3La0/VICohh7BquaG0OAt9VPGf0oaGL1TrMUrKRlVD8HCyb+/bF6H60B8iJF
	R6pvyaC1ctWdzER67+g8oaFwNMyZIpoQv8U6mjlXc3823yJO0UtmJC07Pi7NMJxhMAS3sZp4NY5
	ZU5QnmVn74LWe82fvMchVKUkG2ZgOnL6bSObnyXwwi48yRg8VL1Ke5R/AdJ4C9NfqGJUl+vZfVB
	8q8lAnu8cf+WGnq3HjuQtERz69D1OMWboSg4EeN2i+YoSJs=
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr89478285e9.12.1798017017999;
        Wed, 23 Dec 2026 01:10:17 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm249853695e9.0.2026.12.23.01.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:10:17 -0800 (PST)
Date: Wed, 23 Dec 2026 10:10:16 +0100
From: Dimitri Fedrau <dima.fedrau@gmail.com>
To: david@ixit.cz
Cc: Sebastian Reichel <sre@kernel.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Thomas Antoine <t.antoine@uclouvain.be>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-pm@vger.kernel.org, stable@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 0/5] MAX17201 fixes for stable
Message-ID: <20261223091016.GF101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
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
In-Reply-To: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:45PM +0100 schrieb David Heidelberg via B4 Relay:
> Various issues uncovered while testing Pixel 3.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
> David Heidelberg (5):
>       power: supply: core: report simple-battery temperatures in 0.1 deg C
>       power: supply: max1720x: fix clearing health alert flags
>       power: supply: max1720x: return -ENODATA when TTE or TTF is unavailable
>       power: supply: max1720x: fix current overflow and capacity truncation
>       power: supply: max1720x: use FullCapRep register for CHARGE_FULL
> 
>  drivers/power/supply/max1720x_battery.c  | 55 ++++++++++++++++++++------------
>  drivers/power/supply/power_supply_core.c | 12 +++----
>  2 files changed, 40 insertions(+), 27 deletions(-)
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261208-max1720x-fixes-c2dd3204e66f
> 
> Best regards,
> --  
> David Heidelberg <david@ixit.cz>
> 
>

Hi David,
thanks for fixing this issues.

Best regards,
Dimitri Fedrau
