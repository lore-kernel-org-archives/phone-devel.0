Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972632;
	b=BE8kAt6yDEeaG7g+z3n+p2+MA+1qonQZbYOxU3JnbfH9GOkJU8btVrJ/ma/DdRIY7g+z
	 2WhNk4iqbhxo6K6ShGY1FgrcnCDO890j5NQtgbuH4rqIS5oOZGEgZL/t1r7VNyUG2T7Yi
	 1xe9Z5Lr979d4AXIdgX4pkWGEuyp7FnmzAR4w/VI1chgXrf9ju8LcwmesLEj52QTjcXQv
	 17HocxAuQo2ytynuAwTFC2U7bjyi0dmrUZwGJQ3bINxXiArOxyKfZR92E+dSuVhRx7Uxj
	 UEdkOI/MXoydvTZ9EFyeVMZqJuB/2Xz09ype4iseoSkRV5l1zbvMIDArwGoymW3EQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
	b=bbWQNrDMkPe0Zw93LeinbsMtVEHoyo4T3LbawkmQ7KCA6gbe85ipnStXkU1VGbDCZJKB
	 PWpF8uBVF8nXyvcp3sXPfKggyR7VxjWNBwMUbg0Kh3TbhG159jjF+jewfTbyMQYzno23X
	 1KGZ/DfP/rH5U/MoHlSLl2GsAW9AwCkMKtstYnyb3I7fMvkaPyuqsqxqtU7DMaOlPo4aP
	 D1r/R9veJMMHGVUVNHWOYH+DeYq9MCtbnWD6t0Yhq8DdssqyFtbUprRk7bmYQ7tDlgOEo
	 1OfsaCRjOeQvMuhmx4S8baghVOVZl/73RuB6tcPp6DSm/oFAge21wVXGS7nRS+XuoJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07742606A334
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07742606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef43da58a2so126670f8f.3
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972630; x=1798577430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=jiHXMHTrjStZIcpMpvCAjdZsqjUxlm4t8bfpo3jP5k7S/paS9EjaXw1v3TS64M54kb
         DOauHIHLqZsi1wj2qs5tJhoUhnYix6+U4WtUoR28n7pTqawJbsXnH7uvB7UICgINesbz
         lg9xP5Vz6DHsPIOmc6N7awg5hqbm/T1s6D1c28OhSLEqGI/1ZHDiVZRYkJF+cCN6wVSp
         TvjgBBFoRgAdYi6cHmjl/rWS8Ib9W7q7YE3/TMNH1TZ9A7Bu52gwWNBKCkVPatPGlvNf
         CNEXkm+gPfI6xApYdxWjyfsqOF+FEu4m3ESaxAeS6h41U2B5MNWIedGxJIVECMw+Qdby
         K8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972630; x=1798577430;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=te73gxETMbOAhHHejHTup09uzSekwUWhohDC5QG4+LvRn/rOZEnidqx89mJEy7tqdH
         CPdT8iuakHGeyEtah5r06iR/NlJPivrh2eEi5bDf3PcFENfKIUEcV/TCTAXtkQlousx7
         kHAnGNhF3wIBzhZutgONgZnofUns/9IFXMehUbIEJ+QXFM26n9vzfrhsjyIyOc1ETPIj
         pw4bs+H5wJ/LBLPFpbBl88oY0TEcKXsckTiHfKBnwo4kewSL2WhnAu7gbLcoWig4dgd/
         p7agJ7VqmC+hfA/EepKxOtX9MgfFK42qMt1sCnH1kYSyQXldCyO4qB6h4XRtE8odOXBy
         auJQ==
X-Forwarded-Encrypted: i=1; AL+hErH0Nqlb/N/AZpCY/w5ShF7BaJMlipLqLTlPs/LstM8heNrNkq0TLj7m0u4soYKxhHlVLSdQjBG41BcvbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzbeKGxKEKzQxiSQyQAp1mhzcmWd7LgXBL/3HT6Evf156svGlN
	9cgBvQHYeeumkS4jzLO39oNZPprXY88KthTCBANPt4mcgLLcAeajMh8C
X-Gm-Gg: AZFdTZckANj86+wBxypjtoYtFXcizBi865Epz/edfsqmXYuuv8QB8dHD53njlaiMD/4
	HSgxw/cIsqdDh7WndWKdbFzo5aZfw1QJyLN2Ozrkdr7q3v3BiifViwL7NKZb4OIcyIqiFcB2iTA
	1hjQ2V0saftBh39fJBb2hM0131u8uM8qDUiMnc8O/xv0wWgC+YL7bcP33WNe86ENQ/E4uEvZ+oj
	ixjDw+8EZaOGxIhOL91ggmKRnrHJBu0lyU5Fz4KuIpI2Al9Vdx71Y/hJPYAB+qqX1hevdnyb3SD
	1NQiTNt+lk+JcNPQCg4XWi0m0lRabkJJXIvDmPFOjWuh2MIP374U5hpSekk0jfRGk1Yt6FJB3Tf
	o1tN0wDl12zntGGuyPGQZsY3hOr8kTSNjTCSv2WPAFXEQftJk7QXjMgYAXNRrU93zXFe/4lVBxU
	TfSLimqi2yU8PB1c6UX0RokawqJrBLgfH++kE3uBsw5aVbsfnyboVbg0ij0H8WZUQYWpeWSHuyi
	fcQm8Mf5X7+PJANoag2xGiQsfO9TBRJmRq0ZOFL9PCYaPh+8UW0KiuSyv65yxr/EG68/FYWrwym
	b+6JMMDHoyXdP71rlTfRl2qskxq0ri+HZFsTn/Hw3vB2Z8ZryRJudCyr9PhqOAotetPFFxY5jTO
	4Ma1FgGCk6OMJ4okpDVA/9kcuirs/AXm++dM=
X-Received: by 2002:a05:600c:859a:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdcf808602mr51939965e9.0.1797972630173;
        Tue, 22 Dec 2026 12:50:30 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm207041975e9.1.2026.12.22.12.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:50:29 -0800 (PST)
Message-ID: <3fd8b506-2dfb-4974-9ddd-3b93d9cef4df@gmail.com>
Date: Tue, 22 Dec 2026 22:50:28 +0200
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550) with this driver on top of
v7.4-rc5 (SM7550 support is not upstream yet). The AW86224 is at 0x58,
with the reset line on a TLMM GPIO.

The chip ID check passes and the input device registers. A 1 s
FF_RUMBLE effect at full magnitude takes GLBRD5 (0x3f) from 0x00 to
0x07 while it plays and back to 0x00 afterwards, and the motor runs.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
