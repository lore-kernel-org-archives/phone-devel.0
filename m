Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717225;
	b=HILimzYZoa24er9dAyD5v2YTGuW4nsB9AGmnIzfLO8sBcQVf04Cf+r6SQdZJ+4Bliq8C
	 YNzGsj9MKsFzL5SXo80NfxdjpL/7GWbIddZFzthPTrYnSyxzcW9j5ZlpMD374AAbMSPlG
	 YgtU/2ql6kAGmIBovp7+BiqQpXRPt+65u3zgjERnLPPBdNvaDmbPVdq0AD+ozPRzCITQ8
	 7hR1VZpVoIprbTNmCOFstX3wD01BqHbwvLQqNH4W66darxaGXw8hjPx19jnhwHufkydH7
	 1pTiUEbBHfZuzDNkkmFrBqBR5KwkckSerj8x0hgPYl2fl8X3NWuFmMRRQX4olm5u8/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
	b=ooOZ5bFK34xL1NA1X2XrT2R4zxSHTCBgWalSQKkjby55qws6HxFPvE5GxkXWRlusRR3h
	 1wSOrPendaXuX2axLev66GWOPaTMfyOcKnmQwQjzQFX2d9IqGYLWZwjlh2a0tWiaHcX3m
	 PH+x8UNAoLq9j0q53hzkqz10yNtiSLhVzmSbQRqw2YNd0TDeAV8RqZIRUt/T7d+1sGcP4
	 apbm7ACSR18ld17UIcDEgZRb+jiG81ZhmIc60TDprZ/xFssSHAyYyiF0S2CZ45WD/Q4eH
	 orVZ6M8ipCi+OgxyeCjpOWvJCyW5k1kH1A4QxbZLoH04zpcydmRlUuQWCq96lcNFpsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Mgj/jkdi";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E200606A68B
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 11:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E200606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mgj/jkdi
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so51911945e9.1
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 03:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717223; x=1799322023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=Mgj/jkdiTNYRNjxBJsSle87D+3EMdxEUmlF+k8Sk1fqylgrfVdoY8Sy3VvuG0OdXyI
         PonBeUlJjmJMPZ5pgnyegW6KGtMZ7zn2RbDohoILQUS73Lp0sFaidvALy1CXLGZTGUpx
         IkOLwdC97pfQ1+8MsN1Lqt3vtxspznw1WWLVdqIwOd/c2/XPsn4nrxyE2aYzEr5E5QYm
         dxjS/v9Mvjd3LGmimO1/YcIkAs9XzEVBUV7HLzy2MDjU624uVJRgn57l2M+zBFQQd36E
         WgPrVVSUYdVcSQf0Ka6ZM0yo+bgP5R8uyzOYgYQhEI0nmCQrpA8BF1P7g5+HBUCnH+LJ
         ORNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717223; x=1799322023;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=rk6sx4eMawYj3MlvFwqHWgEfK1X4vdOD/qgZGqmrlbr+fNNwkjgBjwUJ5mPI+Z7glj
         CU52n53f/k+3HUZC7sX5nTPh+BfxcMQ6/KYuCVAnpIJOx1F7vkkShglMG6gKuJa8VRwa
         SFKKJoeQjoMG02wyQ3SPCD+GT0b2CJQNvm5oDTQ2YUck1HVmsjGJiKUjLhUeQdDqe7h4
         MJ4y+ERQ/w7NIOTs7ZUAyrAoqfYSbHzBfgSNCDXj8/h+ZA9l/Uum9tK61NBH0ZXldWj0
         5PY9W4fwEi9HGIptT6nG1Nh3pKZc8bLtvS5hez1guUZKItU+sDqfyLo7PKirqITdIcc2
         MuUA==
X-Forwarded-Encrypted: i=1; AL+hErGbPd0CdWan+eN3TAVzZxiaDqMid0n13tDXuWNkBQPGSMH8z9xt4anaQ7ySP/I3Yua9gCThrjMF8qXG9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIfrHpH5hjCOR5hexVO2//tdfrToMl2K3JOLocYVSakZRh2Em8
	9JUgyAbylAoKP4K++a6ZSiFR3E5oT291C3OABG0AeO2cBen2rFj1wosEx568mLnbrD8=
X-Gm-Gg: AZFdTZf86/Zcsx8oYvHGtF9B8qTqWuvrQyEpt3WytS+V5fNPD8FNyp1q/0HzQYi0S2k
	oC/hw6IfHkO0hq5w0q7wc5ttppqeOntL0u30QfPj1we8LQSPB5dlRvm79rUipcKT6qyF5GA26cK
	p1tJBKdM0/vcthm2Zg5K015OefMnaRCQQaTmxbP9rZuDm9KILAso2P4liuT8sprcBCmSzqC7j5F
	MnrdEtSwF8Gar0lahVoId+GV5efTdvfC10FuBpYLD0iAJ0Fi6SNXoESnJKfLY4TucRHcs9fw0NA
	mmE9KPPjC1/NSs09cemrgkO5Zt4+bQ0YtyDFQAm6QIe6BslE6ehHNa3zsrsjejKQwyNgnlmSumQ
	n8NsUKmzqkwNuWW1ZE0L+4oRUuDcvj49/vrVyek2bqw90mRKJJqUyokD8Qyxn01u9YZkAR7nLfw
	olrAUWCZs3U1FMUULI+KjPD9Pi/sLFJ6VVgnRte3QYVt9wtCy2QL3ekgw/yvBmygqKQHKmlaWuB
	3Q0HtQ4c6l8mhJ7yX/WnaKr4d6/draOij/G41FPv1UQTnJ85oqQwoJD4TI0odi0uYDDQl2DZD8r
	iR4zyER6XROqyoQxIjWi+t5fHGV2LYYpk9kfh3T0IoOL1pGjpMGPSUCmqZJZ
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr455258255e9.4.1798717223341;
        Thu, 31 Dec 2026 03:40:23 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1097558945e9.3.2026.12.31.03.40.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:40:22 -0800 (PST)
Message-ID: <89992d68-53a5-40c9-a2bd-2bc57e9d9963@linaro.org>
Date: Thu, 31 Dec 2026 11:40:21 +0000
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
Subject: Re: [PATCH 6/9] media: qcom: camss: vfe-vbif: Add support for
 settings for vbif
To: muzafferkadir@mainlining.org, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <-aFlW6-YZzG98WaK8a8ZLDVaAggt1RP3UrKg2_GkC6pZ8eLSDKzdq5Q5aYNicMgeQ_5IVOmwW1MqKY7cGLwreA==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir<muzafferkadir@mainlining.org>
> 
> VBIF settings are different on MSM8939 and MSM8952. Convert
> VBIF settings to be specified by soc specific vfe resources struct.
> 
> Signed-off-by: Muzaffer Kadir<muzafferkadir@mainlining.org>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
