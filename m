Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157542;
	b=dRKhVnN4Ubjithohq7VplMdmYScqBMni+xY3m2mu2M7KgbsKSW9z5pex9+4LCm6ejloL
	 Z24z4DBxOF5IoYa0ukv2FMmkuXgZBDkjYh2iAvfkLuVXX4XaxgAqt7vs9oqIBIVqtvLuO
	 B2etJpT7fB59/5eqAVvcxfDQOB7Fe5YzzBwHKq5w+8z8AagaVAhxHrVhzr54m83AOhBlE
	 xibgppnzu9OIteHOQQxwo+ORgLZQnA++vK2w2U+8gbe3FAzrimF2tkFgkcBzdeot/LdDd
	 3EC0m05CpsI+NBzByEz/iJe2Es76aJwjIpshX8Zulf2Xhkgtiqb+L29ld1ZKu4oQ+Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
	b=0Gtj1Y6nxp1PYJgFgCHLMjSfOLXnUIci2xQklE0QqH5m2pH5UHXg/0NPyiZDj1B3747V
	 CDgs+4+3xZhnvdllkF3QNGmsnXpaGjuTjQgUBMz/MKHXz7dD8v9oko81hxR4F5OSa77AP
	 FNCwzD32DjheHdlkEqZPtgTCGyRVXee9xWn9aSibuebP6MajKXqtTP6iY+nPGF9mY/QHZ
	 EGkSDgwPZphUUGMoPiDwfQpGSQsQoAeeVOrm+jw/jtadewRIMDR433Yw5upLfiySqxPQN
	 M8gN7OHmKYPzNgjOcc9+AFsPkYeiyZ7HZS6Ma4J5FZdk2Cnxb6vz/g8aSB272M8fEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="gCw0Og/7";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8518606A329
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 10:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8518606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gCw0Og/7
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1005634f8f.0
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 02:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797157540; x=1797762340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
        b=gCw0Og/7wtjIBg0Wa9sK5YmfoQKQkUqnXw6E4ZUF6tKthWxSRth1mxIDkV4nm9b09f
         gdZld7yEtzD0Q0Ure6fRUPuvgl345K2/HRGmXV0GCf7mxo2vyLb4QgJZl+Oo02qzgVgM
         W0khMgEDOOKXoQV1Lxsjw/Eq+uxoCj+p1sfzpbsoOEkLXW5RGLU6quDSnAZx0aBtg6VK
         7N3kx2ZdUOQRS26qbYBTUP0b4xnPaGiaugdGqGBJaFhcGqho4LkFViPx7G21amd+InGk
         ARyM0X35NkMvn+b4C8qz+OdeuKc9ynuhS82jUFWvrNmk0YH5RDb3k+jXsHsvp7OcfCiI
         9R7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157540; x=1797762340;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
        b=cgAryKJtuwnSVPFG+Lpk+Ni8k30+x/gXfC/RhgjDI0IB8BHlCZ06yfWYdm20IviBNX
         RQKsoZQt/O6JSXdYuX+w/1IEYrRmGhcIBGhnFWzwhbGobItegrNpC7BZGjOr1FdP/ItD
         Qd3Bvd2ljthyOz94VWL9PwfMELkFFT1QL1ithLS6R2qtE37WbOmS9350EmMKsHjTeLyw
         ZSG7vYojr60xhppkoImlEAmtRHC9qM1yB65cFlnuEXR1fV2pbyDHAXQ4EgbZH4me9OI8
         g5KScSVQpi8M6XigjoizKRWVO5E3IJLZ0ag6uKeahcubm2CjwVZusGGlMPnSOLjI5DTI
         GFrQ==
X-Forwarded-Encrypted: i=1; AL+hErFdNb1mYUGdaB55yoUHzzAbx0TR4BJuEJu2O/erSGieGfHImvjE0nC+XIzrPNC/cws16al9XWG5oFRZoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEiegUzIc76Sl59Wl24JSyBgwAvuL2CVYhXh7hZlS94xOZoFo7
	rIr9vceOi0NpT37c3kHEm7SYoj4FxCQLaZkijnroWOdMJp4xPPR7i+fR0NsOkTnYKmvpqhAhKLm
	YqwakCTI=
X-Gm-Gg: AZFdTZdothZew6Q91VPDYO8Y46SxYH4aroQAa5Rpegj3kLjFM5/1ZhzHLvQWaGZ7s7g
	kmz4a/eISNcJ+5Q+Z+bRpOZ8KlUJU/uNB4XQKEMc9EL1Yu5zKz3DXU0VEduzxuXciGjW6QC1Y6b
	udAXiDmOiUA8ZKjQXtPPNf1Oee6+Lix71b5UxDrXoAzqZUTnANxGAtXwty3SgNZvGiI0Z4TcYK7
	F3jUtNMNXTeJG5kjNy+YmqMdp9AVAjLJ7HTL2ukXMa874/nbx+nGKU4tWRTQgET3dYV+LjzHDhj
	uGnQi+s8ZgoyEfb7AdlDYXgPUcZq92GlqwswsJ+tbl2GrlkBMnXszta8gkFTKZRN1ezbc3NOzMv
	4Kk4qQ1HQ6nze3Ehf9LzYs0/PiiARSxt66n4dgSC415bpLhg9ErpMUCMCWvxhD3S8OrNj9Fl6ky
	15eeiN5EmFle1IO6EkWZEVN2K0CABYUWuLKkIlCujWVa5iymtgsaHKC1lGZ4KxHt+oNKDRCM9Yz
	4XKQUCf8qvJdt60vmZEpL45hZUYPxGgyiOog9d+/2WS73zvuBxSSEpznwYbxhCesldBamlvZZ5X
	jb0u1Y4w7DV4SS/4WOH3odZaDukssskuj0cm3S+Tuw==
X-Received: by 2002:a5d:5850:0:b0:4a6:4862:28f5 with SMTP id ffacd0b85a97d-4e4e35ef942mr7097100f8f.3.1797157539632;
        Sun, 13 Dec 2026 02:25:39 -0800 (PST)
Received: from [192.168.0.167] ([109.76.11.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cff1sm2810590f8f.42.2026.12.13.02.25.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:25:39 -0800 (PST)
Message-ID: <bdd19646-285f-4bdd-b19f-8cf6d8353a80@linaro.org>
Date: Sun, 13 Dec 2026 10:25:37 +0000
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
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: David Heidelberg <david@ixit.cz>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
 <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
 <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 09:30, Loic Poulain wrote:
> Hi,
> 
> On Sun, Dec 13, 2026 at 2:16 AM Bryan O'Donoghue
> <bryan.odonoghue@linaro.org> wrote:
>>
>> On 12/12/2026 16:41, David Heidelberg wrote:
>>>> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video
>>>> device nodes")
>>>> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
>>>> Link: https://lore.kernel.org/all/20261104202313.72494-2-
>>>> allan@fatecpompeia.edu.br/
>>>> ---
>>>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>>> Hi Loic,
>>>
>>> I'm afraid this commit made a slideshow from imx519 and imx363
>>> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
>>>
>>> --- LLM measurement and reasoning below ---
>>
>> Too much LLMing already not enough animal humps problem. Simple
>> reversion is the wrong thing to do.
>>
>> "Sorry, Mr. Kim. You may be the Captain someday, but not today,"
>>
>> - Check the DT for the presence of iommu
>> - Set flag if missing
>> - Use contig ops if missing
>> - Else use previous method
> 
> I found this nice/long thread, I think this matches what we want to
> achieve: https://lore.kernel.org/all/20250102-b4-rkisp-noncoherent-v1-1-bba164f7132c@gmail.com/
> 
> Regards,
> Loic

No I already investigated that, the LLM suggested it but, user-space has 
to churn for this.

We 100% have to change what is in -next right now, this is a regression.

Adding q->allow_cache_hints = 1; and churning libcamera is requiring 
user-space to change because of a bug we introduced.

It is also possible to use q->allow_cache_hints = 1; with the existing 
previous buffer allocation scheme and the one you introduced.

---
bod
