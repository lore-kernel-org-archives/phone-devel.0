Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771305;
	b=MwnmsMiZaHVRkEvcvQyrn34nKFq/2ef0KJVhbcttbcoPqEPaoWF9apIlkm8RqAyQX1h2
	 e4a8qyrni56GtVR0KP5D3x28Qoh4abDNBbzDLH5JsrbTtlFesf6L1gLk8nl529VLgNYWM
	 ugtr9KeXtcjNFbRusZSdK9jXNFOwTSjYIihKOXyn8CHDZ0BvKudkpDFdesrUrSvIyUIXn
	 QFOYih/7TUMnlH190BkbWPaXB1sRa1GUVSjfoS1/0mxg3OUae3Iz6uSQnr3/HAccbbLce
	 C0F+LknI6ri0Ei7hG8uWr5hndfn0Jj+d6He1e7NbQU3O7I4g0PxzhNN5yvn2UV288OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qym3Kz/zJKCcZ4ytwFTxjjpVkhhAGLdaTjGB7dQ8UKY=;
	b=cJmj6AxZbvBPbSA8pEdiHA4P4gBqJ56SfT1OWfHyD9jUQfVakYdqmzrL5AU5335hT/ZK
	 4iuZXwv0VyI8viDtru2H/Yd4SV0pK3VLOHwuGZmDTPED57toY5ts0aKDPebiUDDFgkXTE
	 RS5gKnTQ2xwt/rquhLq6ymKoLCrQxwgIgSDhiE71cTiM42b1KmzHTavF0baC+y0OtPKfr
	 ksSeGuiAzHkDFnnQHl0zIM2wJ/vqwbNUF4vDgtd/K3ZAuOUag7ruIs15CFSIKWNItUTa9
	 Ol6o7zDLGrPzSfe2mMdJlVzdeHJsNCYbrRhuAo9rnRNo3VaUd/RiCay57Nvw2mC0guA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGxvWPqh;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAB2606A325
	for <phone-devel@vger.kernel.org>; Sun, 20 Dec 2026 12:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AAB2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGxvWPqh
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so3324935e9.1
        for <phone-devel@vger.kernel.org>; Sun, 20 Dec 2026 04:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771303; x=1798376103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qym3Kz/zJKCcZ4ytwFTxjjpVkhhAGLdaTjGB7dQ8UKY=;
        b=cGxvWPqh1GUE124HyUBcwCUbCn6yu2ov1VJ5mVNeBO2+Iw7dIgKYa7zv7nWPwriPsW
         ZIqJ0Ipdktb2/KUrugwY/SZ7oc/UMnqFwEXuHhsnRex8SdzOMJtu4n8WV/AvXO8nUN+/
         /tBWPl73i/z8Dvngf+ST0bgiECi+/bASA6tZMOlMvpX8vvQJUYRNp7g/SHQazGGEjuaF
         qxUoLzVZUUCsGIrjJRzWoi4SbU4FbP6+8aAYYM/SCfkLNI/+lEHs7s1rTSZCezsDnoN1
         0f/+oViCOR4KG+fs3YHTJDXtbiRTQZbi70Hdivvo83H+PnbbsARpMbJXhADae6tjvRGl
         ZfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771303; x=1798376103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qym3Kz/zJKCcZ4ytwFTxjjpVkhhAGLdaTjGB7dQ8UKY=;
        b=EXqi4Dlz96s1ZIjNz38f3f9ZazgfEZuL2aORb1AQLb4E6QhOXN1YYNHFoUgVmnl7W1
         TBTPDWzy/1JTV9kZIUXSbE70qucGF5bi3LPZ3ZvqeFbl40tDYE0Q3dBl+b3mCOejdo6x
         7bHE2eU1sHeethULB+Qg+fIHWFZ8jNGXt2qNNRvRf5CCWGS+/+ayyfTFw0LrXsrNhCba
         A2AxCPRz8aujDlpHClodP+UfcKJ1pvrCnvn5BTs0Def7jEo3iI5Spe8KAjuAC++Or5T5
         FidbTOu+O80WAiUKaL1JupCh8cKwkoFT7H9TMqnci6e9z/geg+/9LqFpsD9QOrP75KjY
         F2MQ==
X-Forwarded-Encrypted: i=1; AL+hErE0Nan4qfZTpFYHlv4K78fSoNhvyXyrB4Y+aaJB3J+JaHhYyA2zd6G7TW8kyNtkdQzr+b2mEUP63QkgWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE23dln3cUlsHLaalGU4tG1WCPnl/qH/mUJxICemPJU+mdwJD39
	7Jjb/jqG6nUmi9vouMFV5o0rLLtv34QCQ3R3Fnu5gt8lSdi4wURnuiB54zZFAj/+
X-Gm-Gg: AZFdTZfgpIyo286C6zoSH+jpAfdgmvV4DlJ/jCP41Z8g3T4yJDQLYdtT89jZ9PU2h2w
	CGMEOrKZVVyAOlT0HlpYAwSRBDsdPC7p2LzinOaBKSHxiJlsjUurYbb6Vq/DqMFy9bAcE1h1J8B
	UOYUHbzLCPjDniGBrviIzSbR12MTebcZb+jnj/XHcufdYS5Csv5mefPvI070zWdC0TBw02nz1Rg
	czECf6sGbKueE36ZE5dpkdZw0Szo1yXatsyGwgYrsOGmgTH031UyQgd4AucH3aJbMy9rytmL8mT
	tA0tNyqTbH1VbDdQMs2dpOSw3rDJHmLLd61Xmezch7cHBSRmkbfSPa6wtcpNC3C70GD49TDZ0eP
	TnjPKLj5z2hmB2jfWHae9nLbaGKl/OHbMcis4C95niAhd64CsJer5UmTU2zBjyPBfADVZt689nW
	rTTRgsxW/IUm9e15eeu7ba/V+rA6yMhUbsyIikpMxH+IR3rFPYXL0fPPZ93sZukMD6kf3CL+F4j
	G+gwM6i/CJzIEr0QuXk1GrbON+MtQnRSoR5imGdhkklK++L/+xUwNi7CU35i/tIWcj0TcztQq9V
	5lZQf5I5g3jchCQiOW0HJYzoRvu8Yq7RJciF5C3mLhB8Loiq/N+aO0LBypTEEg==
X-Received: by 2002:a05:600c:2a8a:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdb77576e9mr30754855e9.29.1797771303231;
        Sun, 20 Dec 2026 04:55:03 -0800 (PST)
Received: from afrika ([154.119.99.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm141802125e9.0.2026.12.20.04.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:55:02 -0800 (PST)
Date: Sun, 20 Dec 2026 14:54:58 +0200
From: Sicelo <absicsz@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
	phone-devel <phone-devel@vger.kernel.org>
Subject: Re: Drop POWER_SUPPLY_PROP_AUTHENTIC ?
Message-ID: <ayfQIp7vV2coQijM@afrika>
References: <f5a7e1bc-bad8-4c3f-a83e-c11a638834ee@ixit.cz>
 <aydwWboOljZXcqfs@afrika>
 <9113a7cb-a378-48a1-93cf-d0b34c51a916@ixit.cz>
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
In-Reply-To: <9113a7cb-a378-48a1-93cf-d0b34c51a916@ixit.cz>

Hi

On Sun, Dec 20, 2026 at 01:08:43PM +0100, David Heidelberg wrote:
> > That is exactly the purpose of this property. So if the hardware is able
> > to report that the battery is non-authentic, you should absolutely have
> > the driver report this.
> 
> Yes, I'm aware that this is exactly what the property is intended for.
> However, I'm trying to assess whether introducing a driver-core attribute
> and a corresponding udev event is justified here.

In the kernel driver for this battery, this would be treated in the same
manner as POWER_SUPPLY_PROP_MANUFACTURER, etc., since it does not seem
likely that a battery would change its authenticity during runtime.
Specifically, power_supply_changed() would not be called in connection
with this property, thus there would be no udev event.

Inside UPower, the property would go into a struct UpBatteryInfo along
with all other 'static' properties, instead of UpBatteryValues. Thus
even in UPower there would be no dbus event for it. [0]

[0] https://gitlab.freedesktop.org/upower/upower/-/blob/d7f77cbaa39e59d474a253bc6de5a15ae0cae519/src/up-device-battery.h#L52-L106

Regards
Sicelo
