Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124597;
	b=HotP5b3WZ+yOPiLdxUvwyYqdadteQz3gJrPvg/tXMA7drx1N2KQAdPCI4DMGqY7OnW4+
	 dkw/zZPfXHdSNlamtGKOIreRB1u8p43H9FIVaCeqE/xuTkqu6abrBBaGJ6/ivIxsPdUhY
	 Ty8GDW2cQbujQ3/jLkHbyLlWsNEDnA4CU85ByERZm5YPTSySubb0L7NG3VWSyweTBI0QJ
	 wLn3PJdtKhoNXLQ+pHeYQeVvfKXoFVdZ2IdXeYuTL7vu73EibI6/1hVG+L7mxS2DfX0SV
	 P0EsMfHrXZZPRWuKCw9ufExO9UpMjCDnXjOkm0tKspOP4O4aC/yy634WI1Qwqr5Wksw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
	b=JKWMhAU8iTeEom58qei/cbRrPT7KQideZ2cpxcxSoHDoceZYYmKE180I2CyOZg/5HNH2
	 eF8SvQWTg7iBKo585gBlk0v/I6GvdJLf1mHHc11xNsqmSVTVsCoCWvuP9/+hHzgPx4xI3
	 F4z1/qhf2q6Yq1ipznQHfWRHdVp2DEgVH8ZaX6xcoBA6D+Vy3bgay/Nb4SYqZT2YOc1V6
	 Mv5A9PC7gWeo+mcIlZqxabJGDZjQhXW22UgKjpGdawMMEFgqR2e3XAFe8NPpYPfG76tWr
	 g0KrY/IuYJjE2u7RLD73egWiDQQ0lnW/Vs+ilgyhNDpY1fSesx2phOkQOYA4+/yiWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIkd+ROI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DDC606A32C
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 01:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DDC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIkd+ROI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso13676025e9.0
        for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 17:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797124595; x=1797729395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
        b=lIkd+ROIit+SnG/e8QqpZbkGnyZdSoMWe7Yu2hVPJHsFJnwvDLujamKt5A5GBwN+RR
         bKpszXZb7CS6LC8rbOhmI45NQbqYz9ht6j15PcY9LVt1lkC4iBoVN8Y8ixFFHS0Atewx
         sV87f4PRzHH0SjDoOFRw2yRHZaXPQFQR+FIYLvURKKv4EgreMHJiMokvet8zOLC2MQna
         bqkHbNyu092Tdty6Tjd39TK3VgFBtgrdXSw+oa8Hq8BjT5op46HMFGkNU8F2aLUMUKni
         PeS4BKbd3Hknv3UeSXDX3Hww0/aavJaVVyHCTZ7hAKiDGGpNTw+wlGfHOyQeyAOARE5a
         ffEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797124595; x=1797729395;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
        b=jazj1pi/4VevlzypMvergVydZpSyV0EOZA5HoD8IZ8JBHr2eEA7Hg0pcX8m4TDxvHX
         E8DfzyCZYdUZLf/uL7gYQPWk5exFV9+o5lqXPCHcjM/SQn3PomjNgP+qnzYISl9y9Cx5
         H+rlFcQSHitMH7NlwPfFj6ds7B8EqKzBiny6AANqY0JZ4Q7ry82v3+nneTu6Nlu0tN4J
         gDI4TKNH4CqQGpd+JMV54TlTMsGZXGZGYS2Rxk0goSGBDVH7kcboURqMt6f+mUzHdc39
         Yghf2jWNsBdqfdeBOkEl09G3l678JuvyVgIyYURI8n4fVAUdhQe28d0kFUvLwiiHdv0l
         Wd2g==
X-Forwarded-Encrypted: i=1; AL+hErG/6sqCautsZMPYcRHOCgHvSGgUMhOXlqW58Vn2M1+ptr9Y3KY//T7QoAop9j+mTIB9eeW2Kzcq2VyN2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9SHRo7HA49V6BeDjM7T3iDbACK8JsoDiQOBeSkYoZfyfXFlPne
	Wq5VaopnnEo6vQF4z66kS2ezSXxq2zUJH/Nny7Vd3KlEwAUHehlVW1OdYpwbcSQmXQw=
X-Gm-Gg: AZFdTZfaHkfmAGynb9pFL74ICoFV6AwWygOa0mR8S2vZWJOsVhzbiBK+WnM5pAu4pRk
	XmKXI1Z+5GhgQeTH7lXaSqLsECGTgu4BezHZzzkAhgFRMeJi/2p2iPa3ZZQLeO17SBHRCGbJ74T
	Mx32J0Wm8EqsQui/AlHUtp1raVZ0W/gAaCtjfcm3rwvEM5yBfKv4+60MYW3+MSPLtGVharTs3OP
	MSp9sBUVuL/RkbJrqDRFC+Mipx5zCJR6yNc8Iy/h/l30zQwOch6lch2MEFSn1dvawvYhfKleJz7
	J0qnyTfBPuF9g4LLQ6OcnFAqJRRox0kt07qFFlwrgo6ZhThcT6shfzQ05GD5thEvd0X8prpOVMw
	pSJn3ILh3CZN6RyLU5urJyubzJT3DgeB4eMnLkfZy69JykjnNoJJlJYGP0EQC207JxaYtRUdJaS
	cTTZzvLcopzjSiGgSOk3uyMtDVwWlw2JXGfkUTGTiD+03wf5GBdLm+5rUZSKnyy37QuxGLAm3OP
	6H6WI1T8nOnvwnefnZHsBTc1pNxSjoF5bcLogIRL4keE9hv6huykGOVSV1EpVumSpSEFrCUCVYI
	sO3dJyio3/IsIKxf5CL6dVrkDlSTZeTanUfNtcmLZQ==
X-Received: by 2002:a05:600c:4e41:b0:4bc:587:fd64 with SMTP id 5b1f17b1804b1-4bc34d849dcmr48927215e9.24.1797124595360;
        Sat, 12 Dec 2026 17:16:35 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152882sm848860f8f.3.2026.12.12.17.16.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:16:34 -0800 (PST)
Message-ID: <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
Date: Sun, 13 Dec 2026 01:16:31 +0000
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
>> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video 
>> device nodes")
>> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
>> Link: https://lore.kernel.org/all/20261104202313.72494-2- 
>> allan@fatecpompeia.edu.br/
>> ---
>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Hi Loic,
> 
> I'm afraid this commit made a slideshow from imx519 and imx363 
> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
> 
> --- LLM measurement and reasoning below ---

Too much LLMing already not enough animal humps problem. Simple 
reversion is the wrong thing to do.

"Sorry, Mr. Kim. You may be the Captain someday, but not today,"

- Check the DT for the presence of iommu
- Set flag if missing
- Use contig ops if missing
- Else use previous method

Transwarp achieved.

---
bod
