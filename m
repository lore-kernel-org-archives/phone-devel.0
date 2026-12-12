Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116547;
	b=maItRIVg9bRS770rniWfknSzTMsXumjprgFtvcCB1vv1Lu19loEjzZR6lFhD4Yxl27gH
	 87RgZQ5Sm5vzq38wcrfFwOxC7EMV7osemvmtQpFkUa0jkyd0XypkQhG77EICKd4JIveFV
	 Hbo9Oy1FOB8FQxJZW1QJymnMVElkSPDEKK3L5RHmGfinaPGl3LcUjDJgehHmLnmkk+6Jw
	 NWUMCWqcZfDdxCvLY7LnwQ7fkvIf05WxiOntD5qRd76RIDiTnhWoDHnOaGqwJq5XN/nyM
	 B0R6fCkvhD80nxR/haES5zL6s+qmCh2Km3KDIJdWONiUYido3BsnBZbzcl/JMr7icPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
	b=fLFjLenWtk97XfJWsRcSu/vS/cMvDh/XncTKoNoqcQgbDwy1E9Y31LcmfPMr4NTjlUAj
	 My7nnm/KCnR0hXcnWyxDt1D2uGfWF7VPIBhnlmtim0ANsSrmn08Q2k7UFRV4zefdNy8Ru
	 4/5XoQtlNm7aH0ZwcBNQagUnFDk1I0j/0lqPrLOIP9eEX+V6pDOFsQDIRxZckqy59jKPU
	 AJTaAHrt9FAmgyD8uSfHFMzYBajXn5H7EaS915dESdajJ2fyzuNAG1Z+ptzheIBO+JiUD
	 4DkwzgkkotCdx9wOUYR1xvKCVLWe37aLyqrryc0NiHrIrFIPD9IOBd87lMaEHNRxUfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZSmFYGQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5786606A32F
	for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 23:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5786606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZSmFYGQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so17086195e9.2
        for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 15:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797116545; x=1797721345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
        b=pZSmFYGQrJoxJho6gmrYuA9S+hcAfOWZPwS3kFsQtt/dGoPSHp4OJx5G4fAJUBgKqM
         GfpwPidMYgXzISESMSsIh0FhL+NwAaULFA+CQL/JuCN1LYrW6aMGpdkVuuvMVDE48eYS
         na9zMjQ7j7xRjlXldZGola4RiW+i3mvFAOAA2rF0KfvuW2ocYXRXKrCYUS/08mHvwQsv
         t8Wim0K+LVAbdINMbfbhSOAA0vu2/The5VGBXzoytGgM0ik8lC9hF1DpMh3WVPYP+AvF
         +lpY9A4gm6W9H0aoiVPEcwTC5YLHxbazYkLTo+RUKA6ycLOv13cdr+Pa+DDFWgsHwI+C
         CdMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797116545; x=1797721345;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
        b=BYoHobBkkoBtZ6s04EctEoG73ED/OxEedHlZIv2O8aSjFpbXW6qQOnfzdQarjDizMH
         Kfxk0O5DFTkM0h27FHZjitT5lZ/uAFC75MwrE0l5xrUevwrZG99Td7BuTPSmFPiqF2JC
         0HCGZjLjsCL8TGhcbf65dUfQF8YuRNOCkJm256xnlczSp25EXWVJLxY68nqR88g2gyAh
         99eaMt4FXEjbFmS4kUwAd8j6scILzyOWz53n2u8TKAcyE2fPx9Wc+Yj7PckGqHqpm5bu
         PWi9vbhVB7sgKkHsxY3XEOksliC2q9eA4yr9TFT3xncHPLHhJ+Q1AvFycOmXNwKjaNZV
         3s7g==
X-Forwarded-Encrypted: i=1; AL+hErF36sIbnnDaJFa1c6dBE9DkylWE2SYxCl8RrQhvaLDxRXZ5j/uqumXzOqT6cO+NecIzVp9EDblItRTIPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q9ClWteAXAZHMi7H7W+SXI2jnR9mE9HkH/IVcDeVZhdowl8+c
	Be6CceSKjJkXDI2G+j8zAdG7UMD0K+VR1j8odkuw8s3r2mpJGcbuYvuhBYjlUnbUcy4=
X-Gm-Gg: AZFdTZcdHl6jpH8xwdjBv3e/HYqzQ/wOcgjiGNH90upikWJ/b5K0RgWf/MmwO41XBkE
	u9hNqTM78uqFpb7R6NVuMMJ10pgz0zuHuBkWtC+AdEZ2ySMd7m20BJWj6uboVGJogmij2TVdir6
	qrQP0Ciz+uIXSi8C2bSIXO2gSYDtxxGJ9Ve/DgGOv7kTodJR7/Uz1HWjcN9Q5a+dSlEQD3nQbDa
	s/cktmqLkrHxvbVpeSJRQsvqYSojUaf/+zIoDVmexQicf2MnM/gsw88XxETlJg92NOrN20yVf7e
	PdU5MZhcBhJoUayop1BEQnt1g3fS1sqAMHOZoSjLI0GX1cBk/SG8TgPnaFenfg0ZKw2H1eCgvdB
	J6MG+gqPIk94ez+11HPJT2xEtPJ3KeBEFajMiOC7ZD/aQKUVqr7RG0xoYYfN8ah0w7LvPqyBorn
	N4NvFkWFEomLoadxKVFnyhoFG97/ddoW3FCBn/yH2w0RUteY97+iTlph4teSlucPwSnlv3DSqxF
	TVlRmwTTDOJ/axnHxE+QUi/VvgN1qPutqwkmzFJmvAILwvt19XcrVpLEdkUnG8dEO0ucJoARs5j
	BoJaJKqxZZUgm7GWuoquwLETRgr22w91FV1TByL8Pg==
X-Received: by 2002:a05:600c:5247:b0:4bc:e426:9550 with SMTP id 5b1f17b1804b1-4bce426981fmr4428985e9.26.1797116544535;
        Sat, 12 Dec 2026 15:02:24 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2615adsm262799f8f.47.2026.12.12.15.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 15:02:23 -0800 (PST)
Message-ID: <202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
Date: Sat, 12 Dec 2026 23:02:19 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 16:41, David Heidelberg wrote:
> I'm afraid this commit made a slideshow from imx519 and imx363 
> (downstream code, thou still, not shiny ccs driver yet 🙂 ).

What's the resolution you are running here ? Could you post your 
libcamera output ?

---
bod
