Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121270;
	b=UV0CrgVeyuUwLq3CTTe/7d93ezmyxM9G7Yvku0A+UzlXTarXre/b+x0mgS00/WgGSHpm
	 jxSyv959zjDSc/zn23x3vqDxTTvCaDCIBHLG5DmZLfbRbBMb6AgmRp5+/q+4FNqGyd5ZF
	 /ge61YKHPCbUQH6LWpVHiVDJONMqbc/yXzY66kFDaNMYyQMJDhrbytxKF8nqxWbkjKCMt
	 yFGaBYkmPBV9l8bJxYliG1OV35fln+Z78Scuc6bwrVYXQ7SltkIrHy4NbiM7gHuDYc+dH
	 W8gPIM9cLI7xmzT6TJ00bm3KKVmBq5kUqdLZgB/GjrfLQLXc+xBDtaTXRkO4vO9CG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
	b=h5M9Z/DN9BrrFtcd5WJ7R7BVn4Ej2ILqpZRPqSFfLeNgo/jLqDTl+7t7LHAWFIXi0CUT
	 f4ULFjhD5zHZijsjzX01C8vQEMQSKR8AIXdETTIblTddWv5SX8rICcYFxYWHUhoWOZ/mB
	 MjNAxlt4RN9QOjCGEBYISjpI+A/4MJljubvUSl/8lPhfFmhdtVdSAvqhuy/uE0ckEdY8F
	 dypm3BJ5qzdUlBiYrO/Yua52AKytF/y8ccvyHwdGRDmEdl2Nkbp9hMUoTZOur/6Y1ewGi
	 x4VK5VP69GsGMtAtmD0hGxhptv7VIcx7IFmxBPQhLND//5pVTy3s0xO6MWqnhIXJwjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SpNdVuZP;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9C2606A31D
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 00:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA9C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SpNdVuZP
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so10671795e9.2
        for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 16:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797121268; x=1797726068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
        b=SpNdVuZPxYLoUkkmCY5RvereNQVHurS2hK8l2zGZCCJRlYOKsuA7AHaKyymCMVxdit
         CK1MvMXZmLtldO2AH/YoTp2V/2imGiC5ywL5eNUGVpU5HHARj5hlRWUjkV1DqtfhxNey
         eyg9c6Ph2y6dOMHe/+6xnm82lp3qKdaGKQvchpr/QkEFYfxkO+YapcmStqLCIYQI2ACA
         HYyuvp5PjlWx72GBOz22CKU5B6LZUIAYNzGYN5daamRyZVlKeZBhK0YEgYkZcOlGiBsR
         QKtJcoXqh7XPuDoL8+2JJLGbaJEhUWqrmI6EA7b9xQy9K1hSGAAXl8b9B9l/TAn10h/0
         5fsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121268; x=1797726068;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
        b=wJPrl6ar3TdkAwr8vfQnVtvWwpp3pdJT96xqBWIrZzwTXu3MADY5rH/Mwe659m+Dtg
         OQybiU+RxlGz7cwKVrh4vqqy7yeZR6WgU81bOD4X+K3odCd8uiRoHOr8qgkfMgpG7G4P
         KK1YM0KWV20Mv8l3bMtLjh9BwVUMYjl/5DIfduqsVQ0jLUKVBqXWdmn+vZsA4/7igXsB
         8sbXlyN6tI935Hm8jNC+aVsrg/+eSo1mq52q9KR9yQwxqSmej4eNEDTAprWs3TyJTx+r
         w1YOc1VQyznZfbNWSI7GazcAm4GAm9uWr2qXCCJwssaCHWZYJn2ombmtoZ9l8MuPtaMQ
         n2qQ==
X-Forwarded-Encrypted: i=1; AL+hErGO4ipJtPWCcgeJ1f8T7Cm3rYpIGQr+e5vhsdjzbOEO88iRQ4NSk1Y5pMgtYanVoJzCrFeLlVkRn1CaZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfZe2p8dQa2+k6OS/pZqd/DibQVSIbIJ0Jy/xx931zL2KCtwQz
	pCz6v4e+VY7UO75NvZdDcc7wjJEaAqYrEp/AdM3VE7lB+g0WTSbyBD5rRFEbiiLwz1Y=
X-Gm-Gg: AZFdTZczU5PyaHDMVzWuUx0r9+2MrBDVB0xl4m/LF+zVH74Bd7LKg4R7Q761d9udLYh
	k96eudK2/7S4Be7PJpsP2TlEdr5R9tSKSTcxg89yKvsqdP+bLWdqc2ZZMM36P5Jd0YRsyxVHUp9
	Jb+PpkQvvO/uOAtoPFTfZfp2fDP1mg8ObjemascNS4EztaoaeNBQ6E4yxq02ZuakwEg71ZDwHVr
	UTwI+GnBshDGFrwHG+1QlnEMqRPgwCjwsgV0iMsBvI+eNn/muQ5cw+UrwJXBqrFolHKGAC3/2zm
	7x6qcCd9d1mGB6Dxy3ropjok4r4qp7XO+fnHmOIdTsoiwBwZd4pcaINl1RvvtQvFX96gUqXNhjo
	C1YADLQaLTClU0jzXIHcyGUKah9p8Co72WtRJKfIwIypfKOwwT9pVeN/DR0op320Pe07ZH3lyKs
	83d/fZCED6RVRaU4JdKvAg10EKLoxxK0dMLZdxxfGhRdf2FachajNRRs/xX0C3LA8qQ5KwFBcxL
	tv7PfqFOLJSW2c/VKeZnz02BPK2YeRVKjvW1ewYT5mc6Y7nC83Q8IhPxTNPREtVeQ2f2Vcq+vcX
	mBgEZXkG35CLJNSPMrG6bep9RIrGY1nLSxkmH6TJAiUMW4f0GdteoMPuaPUJuHo=
X-Received: by 2002:a05:6000:2389:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4e55ad9a073mr3845400f8f.24.1797121267770;
        Sat, 12 Dec 2026 16:21:07 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm572026f8f.27.2026.12.12.16.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 16:21:07 -0800 (PST)
Message-ID: <466d2ddc-2526-49ba-acc4-d60ba37f6062@linaro.org>
Date: Sun, 13 Dec 2026 00:21:03 +0000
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
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
 <202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
 <20261213010653.78eb7817@foz.lan>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213010653.78eb7817@foz.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 00:06, Mauro Carvalho Chehab wrote:
> Hi Bryan,
> 
> On Sat, 12 Dec 2026 23:02:19 +0000
> Bryan O'Donoghue <bryan.odonoghue@linaro.org> wrote:
> 
>> On 12/12/2026 16:41, David Heidelberg wrote:
>>> I'm afraid this commit made a slideshow from imx519 and imx363
> 
>>> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
> There's something broken you your e-mailer.
> 
> See, the above line was actually:
> 
> 	> > (downstream code, thou still, not shiny ccs driver yet :) ).
> 
> But you ended replacing :) by something that causes Patchwork to reject
> your message:
I clicked "Terminate" on a prompt when composing a reply wasn't 
intentional to send an email yet.

I wonder if this response is mangled ? I assume not.

---
bod
