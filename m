Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055412;
	b=rvu0CufO3SOK5g+3NPF43TTIMnpDSfgs/TIjq03s1ciULn17qh2Gmid/xU51VOywY0Z/
	 99ymn8ATzlowLE5lQBqwOOOTd4FdQ+EErC/90Cz0BFjlbEC57ML5zo73xEXyhjhFMFw+t
	 jyM3J9KjzUMxB/X0I+D7aE9sECcZ+yD8bMem8QW6hm09KJ58Tducd+09ZiLIsGiiL38Jo
	 NOo+r18nA1UukBUhk9wMI4F7iCb/i7dkvQaUOkoANAIN+Q/DDNSeb9KAZuM1nWTjiRy8p
	 TZE5r9Lc4VkB7cH70QR0Gfg9g88RnnTC9nr+3RAzQR+cLCgF8gFFaOXCSaq+OfIpArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
	b=z9mE/C0Rf36Ro2R64qdu//t5UVsVX9A82LK5elSzCcX+VGsw9swuYqmWv0534CSfvBlv
	 +SNNUB4oiN7oprFX31eplyB28r1XKqYa/eREuUETLlQzMEeVEE5q+HAWCFYflaUXT8OdJ
	 cRFBJ0v/NIWImzYrG9HN/pMUXduHX5+R73u0Mc5w5IgYWbLVOc8HjLRHyv8n58kk/tS6T
	 YkyXkSQspCbtikS1krZ9XKtRBLSpmsTiKuTaAPCpngwDEEFQuvPa+53jL6K2HhQy9WCBx
	 yNB0hEI3QTYWqIPvwFhsFpY/KN4/hfXa229TPa+AxRP8UZ9DAlWd0zURBOA05OMTeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA0E606A329
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 16:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA0E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae85add512so91826041fa.0
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 08:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055410; x=1796660210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=NmytAgLGADC/q0IDQP7ttOY0C31K2vtMtj//525xL/AICxxhWWs4rsAG/atQ2SLM0D
         CpDmVc5ditz+n9pA6NN3ut/yp9cAqS4hcgb7cxYvg3R4H+gHWoXeO7jSXN3MHaJGimxz
         ucr+AOG+Y/iwnU6HaPKlt6MKyAPWqee90mX9CFjpunxSV4+cYZADbRQ6n5mNmIYn28fS
         567l4aDC2gcVdi5O5RibT9a4eUIA/Avrho8oeWbTuPrGjVKff5MUVDX9dn40r5hAeGm3
         yqo8m1xd7vM0TKh18+KVwkyHuAVMVkHELIhDdFNSns/TAol9/tJBexMnzdmYCc0vAv1q
         3jEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055410; x=1796660210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=T9yOzDP8Oov21lew7cbSitSbIGNAK5SyO23zi+ZEMExNZQhpr9mR/gIBvDx8MAsRa3
         g3KVhc2yFN9XdgGSXot4/1WrQLiMGZF1PPWwpdMFI2uPRsf0EmwcfBbcAmJ3cCtO0AzH
         gQcRiV9/qsS6SLMbkr2zVllQvHwbBHRNYV+DJkd9pVwhabH8SkCO/eu1rpgwec7o4+do
         akjWdFEimr+bL3vw1zNVxEEQq090gKvWVw7DNIZxDrDLzBt+nBX6nc7a40qdNkintGyu
         SCwe+BPaAZrfIShY30tbQ75H13vfLdGVJn7eGTiXSYa6R8lWJJENXCoXIJapRBK+ZQAa
         tIRQ==
X-Forwarded-Encrypted: i=1; AL+hErEidaJcjaN78+jquH4U7Fgp63pBQt8H/iMBP8GCzLNG8xXF2nM+Fry4F41H9n4sqNLc5hE5SadGdFrrmQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9eSZYSwxCcrQHI3pFJL6/MNxQFlLIl6Z7Ng2EYPVHefsWdRvkw
	jseAU1Jaj6yYfKeDuuJqMIrNlFL5RyaB6irt11fvtuQRJpnWQdkhO5ZM
X-Gm-Gg: AZFdTZfTpusdfTtYSmmPf/4yrfXdWxpTZM9hpR72uucMlDfHln/0MpnTGg8Eh53v5Zw
	wDx3vvhbZ8peu8Zt3Q9EjD/Vi/5Nl/6Ra7zTemt79/FYHdSxfSNjYxg+TVWjBUXt5n1RYb3MiOQ
	E+/J4AQRSdtiK0xf7g+lNfs9V4XmjOVmnTuz5alY8tlKAwWEgpqa/qKdZ48+61f8vAUf+ZKrsKR
	GCI1XGnsZ3NFjeQHNFSDdcBsyQwj7DreN56p747RHvLb6n170JOgFp2TKYKl6YhYAICz9KnJE2k
	FqfEkChYcfe2k+S6h0YgjOulQdvnViMzliNgAv3z9/dXWNBkAiZDzH+TDlfbFDFOdWGQKRqs73K
	nZcOPqa5g7CJhkgJ/WrQyO433nUtIJFmHVj+l8Kr9v19dUcqDAe1roZzNc6vmu/m1QHyICZ9r6k
	uVUI87CB3I5YWi1uj/bqZQnhJ6BJ78HaoPfRm6gujYY/nvl4aYtvu1WQSvZ+VCWnV62FBB8tA7E
	IaOSRLW9Fv+s79k2Dz7wanvXnWTnzDAYzQvZJJ+ohgO9TDXjpQnxo5rYSQ4TKWp5/346zWiiDyl
	lIJGS7DyvL8VqEOZgN/jdUHqJ2z1h7QgX2IJfgYfCXM5ds2Iu+pdUqWFQd/Wpqk+KH1IAaLoNvY
	rJ9XLO9Gdlm3OmMVW3rP/VBXGFadxd+wj8C7/hpXKy1i7h6KEs0jCQmn7bqdv+vm+emN0dTG0pB
	xeinBqSKyHu+NW5HUg4AwsBngxj6V88Tk=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83739731fa.5.1796055410290;
        Mon, 30 Nov 2026 08:16:50 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae804ee572sm85462171fa.10.2026.11.30.08.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:16:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:16:34 +0200
Message-ID: <20261130161634.1162156-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 17:11:33 +0100, David Heidelberg wrote:
> but maybe that applies only to the pmi8998? [1]

On PM660 that bit does not exist. The driver writes 2, but the
register reads back 0. When I write 3, it reads back 1. So PM660 can
only do 400 or 800 mA.

I don't have a PMI8998 phone. Someone with one can check it by reading
0xc052 after the driver loads.
