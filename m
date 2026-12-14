Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231681;
	b=hM0/GfZB5mjZIiwSdri+8R1LTOi+peJK1VbS0jp6pmwOnzoPE+uI6T7sucGwW/26LdhY
	 cKMtEGrXUHtE4SBk2dLqKa8Hnykrhlkd5ywbZp6NifAKVd50Rv5azNTTFac7q6c/0QcnV
	 JVAP2F71sIaxTbixeedS83InJi84Mi3CU5T98qxUm3ppTftusgFRohi1R+wAGgpj0bxqs
	 HVNxhO4L5dMmCNvHoRS1hnZ/IfRW7MmnNgYaEmh2uBthdAr81i+G/5knmTsYaB4f5+DXl
	 BZHJxdwyz3meBABGQOfUs/FGUWHOwLBzNdkDpY9lCxm1w28qxu8mv3rMfQkxLS+oIeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
	b=XcbVCaREFl4/1CtMTvelfzSritwXxjxZbUn7CWRgcFhr47xTMBCMp9kwLWxRP6ZXBHwm
	 clMHbgEzFViK6EYjS0CEWBW4Hz8/AzsE7nSFnnioZsc0Vj+Mt1mMhDk5QITItpEfU206s
	 3sxhyLd2ih9UDy3t1yLoUaoe9R22HJIA6IlkifwMHT2N6aLLwmZcP0ccLFsmetgkyZKDF
	 l/qS6i6tk3EUulRmDvPs4cNTqcBF2XdOzOEknyHjp4vEPEYn+dwksJtND4e5NKt7UFV33
	 xjXKSGfg+q57fabf1qiSWRaTllKnQ4wmp5XxaoeUh0kDuVXdEy36QyHr6TsNUv8J4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REpT2PWE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4CC606A687
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4CC606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REpT2PWE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so25240425e9.2
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231679; x=1797836479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
        b=REpT2PWEzg0AA5Sfdjsme96gpKNt2KTg6bKnAIqUorJ4YaFu2kxR6gV8iIb/sJso30
         fiQ+19WRsrSitDTFE9E5TmHrYIP5PCUfBrF61MSJIoIjSdsY/mkAxJwh6V1CQ7kUsSV4
         VE0aJgRlORMLUZ2hG8l64mwrIu1khItk53qTIA2RzoAj7WRC3eEd50eVKGxIWo9OEt5O
         32Tm792JYxbHvvVbJiYJ6ZDVm/Nfj8oWEK7ts8WBhovPLcZO/HsrkUoWXVpxCMZ3mfC4
         4haE7aPcp0K+328ywTqEurBydaGf7nopHdDifzqEnd/C6mT0l7CfwerGIz8TqTM2btD7
         HGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231679; x=1797836479;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
        b=rHpyksGZ7HbHARWGPKEI50zTt3gVG3lHJwB1+CrpNI0PvAUIX5gdCqjKu2qtGp9OGd
         1Ln/W/jFpACdrdh7v87FiUnYMCLnOAhA+76URA9vBBdbghlTxkzFxL0dksEDbBNmKbKX
         LZPpIYTzQaIMUpYSjwfNNXAa7wzKwA181ojWIx5PUD8/5Zg7qdDMTJuwh1cE5T+AJZLP
         oRqbdaV+aSFEVhmSQW/zxmkBeF3wAPcU3tLmbCBWpfzLnTrf6Wx/PDkBn5UnBKsbgLiB
         fpkefgecaoEm0GLHBRg/LW+s2GQOfxy5ZI6O38Kg6M+RVpDjNKuI7p3oJl4AzrQfZ2jY
         Iaqg==
X-Forwarded-Encrypted: i=1; AL+hErEWkvH3XcR3c36+KG44QGanXFD5npYfdJ5fD75CeqfOusBVckSIkkB9bKkLGAmqZCMy2JA8t0jClEytmA==@vger.kernel.org
X-Gm-Message-State: APuU4Z86TiKag0YkiF9lYIneP5zDkqRzLFFO4nDFD47ELPSXAX/PzZu6
	D1dasVZBV/vIZkMZYpiQokMouN4pevYWH8Q5BYae/QUz/xh+cuPIlaa6
X-Gm-Gg: AZFdTZfPu2pykmkx3uFzZPl/77t0UYxtP0hv/TCX7IgJb9MuK/jqYeT5vZdjtzF8RGO
	m0U6uynJTEfxZIrrmQxBdXZzw3uanRARSFSFDUz0WrWxS7808sKP5eNsAZ6pl751O/9q6yyUP8z
	NsR8iSzvRJmAsGegu6xw+ee5BIm3YO4vi2H4pmAUo+qiDdmRyi3/wfg1ufCeJwC+2oaZohOgR1v
	/5To5BfQHuqcuCY5qWuTbZOEEK7fIYBSq1gBhYOF7DzFKjCNqMMO3zOQ7OvcXtyEZlvIT/kCYLW
	FORFkDkcl0gkLnfjcoCCE0wYWsIpz+zQVZon2KEPQfuPVN8pVyEmSevQa0HlfIOO9xNZe+HgDsD
	xbpgU6BNvLNW5EDIiyQF0ubZlOfnLCtMo/r3orr7Hlbm5cI5sYjpftxQ3ByofZMvjeZKe7v+Bdz
	IWrb8RpSm5W8L/+Udp1H6eTqoEDWR4q27haob+lbMR+0+DOecL9ud+SNlDAucL9QAOhBRODTzXn
	LxYE8vN3puppy7/vMLnzfh2aCR+60hpV3CqeRAnnHMEQTg416rBe77okMG/nogXLCEDl0nWZSOt
	Wky+DNU1J1I1IYD4yeW+7zW1J1IxCeJ68eVxc15Mye7V
X-Received: by 2002:a05:600c:350f:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bc368947e1mr91030685e9.22.1797231679241;
        Sun, 13 Dec 2026 23:01:19 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm177762095e9.6.2026.12.13.23.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:18 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
Date: Mon, 14 Dec 2026 10:01:16 +0300
Message-ID: <20261214070116.1262687-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233342.098bbd88@jic23-hlaptop>
References: <20261213233342.098bbd88@jic23-hlaptop>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 23:33:42 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > description: active-low data-ready / proximity interrupt
> Active low would normally imply a level interrupt yet...
> > interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
> The example has it as an edge one.

You're right, that's inconsistent. The INT line is asserted low and held
low until the status register (IRQSRC) is read, which is level-low
behaviour; the vendor DT just happens to request it as a falling edge.
Since the line stays asserted until acknowledged, level-low is the more
accurate description, so for v6 I'd make the example IRQ_TYPE_LEVEL_LOW
and keep the "active-low" wording so the two agree. The driver uses
IRQF_ONESHOT and works with either. (My on-device testing used the
vendor's edge-falling; level-low + oneshot is the more robust pairing,
but say the word if you'd instead prefer I keep the edge example and
just reword the description.)

Thanks,
Adil
