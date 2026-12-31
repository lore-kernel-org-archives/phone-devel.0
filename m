Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717482;
	b=pvT8Qm394pECviSub6SohjG78hS8sw9XFBTdjcQvtZaTMQtFZVSokhur7gXxn6Spzp3o
	 5KgZ+3e5Nl1XUpwFdVgHA3jjgWHZ6egx5dSH5gjlXpKM8GB1R7TEk2OKoVzDQwtB958WR
	 bVn4ll4du81kvMuavWuaJAX6oh9MY4cjVDckjHFyZjg6zv5toqmD9cQtnZUoW7eByvnK0
	 mVuLN4+2sE3n3giNQCXtwvwm1murACNuy4NFdAcN1nsv3GAbB1vtzXlLqirXq80XGJjof
	 62FIp1WauFLeLeRQEXOwV0fbI28JfXH1i56jxSKOvmF17X8mh0XUZTXTYMX0vc+d3sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
	b=igKCykCUFyO5TY/Gqw7NdTitqX4/XjOHqBd69NT4lmE8yqkVwvlo60vyHiETGckpMtlD
	 EpVlfcy0tV/Uahn+ehkfrQ8EGc4kt5/PT21VsbSrPgLMNDKjqS5oXDz+/3jHi4n719cvj
	 KRE1djpvMZKB5rwdRWAeG0kwtk5G4u8tAP9+akyUue0M3XD0xZoJcH6VGVrEr6VDEk5sQ
	 HERwL31nCgEijFNpQjNclNA37DO5Gxbx1RAztsPnpLhRvQmsHGb4haVqi248H9+9l0lHB
	 AHQ9tkkg+SB3F7gHF3X1Toy+sRr7yQ44LMkxOFHEquJIMkROsemSPIZpTO37L+9I7Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BACE606A684
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 11:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BACE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso3287849f8f.3
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 03:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717480; x=1799322280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=L8pIZMDwW5qwEtBGk5kK83DFRO3Wc63TFLN2ctz7Ktg4/htdLOs/Rz+M8ADcbFtHrD
         jCkDGbgbrnuD70meVAXhK39WV7ethLpzv7X1unGpdqtIZBJ1D9teYCgXvh9X5agXl94G
         /YpHA9Nn/wGaWbwGS+jjUKBxwY9svNxZLvw6NgIN8Bft+gRjOh5Zy9f1ghBaxrN12bME
         StW7iG+hmRYNpeABLPq6/7CxDuGbNNes8NI1FOt1KDGrViBpRQYikbvP7Qq2T22Wnv5f
         GyT3yI5e5VmgWmFUFFUrqKuYULubWnjBo2aR5L5JIqxBNBbGnTUyp1Iori6A5uS02QJm
         U/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717480; x=1799322280;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=jvEKhRPf633sWSznibzisCi9PqTUKUCD6YX7Bb10x6uef9Xv+4wE+EhzG8D4PZzASD
         +DsFrlGnalnXjuseV1kturF4F+X9q7FDxZEAsXlyL+A9DqAaHonFdu4UKAPTVfT2ygNc
         5a9GTyapwbkwI/BTuEvFgKESl3SVocCM0nxuNzQnL21l0pWSBgs4l5e+gr6MTFSTlbUv
         rdD8aWQzyxGm5S3a0GMMepwif76lo9oWg0F6IodDg/3kd0WeFVDzONm+ulet0k31wPMB
         +FDC9SFKPWRW2y3mu0AA1sMV6FIeb8KJq9E1bDUxDxGRGL7oNwRNpOfhdLkwa/xVumb1
         EiNg==
X-Forwarded-Encrypted: i=1; AL+hErGDhVzR5gd0yYz4T9v7USpVp9V/dUgImSvtlh2aBxYm4xrY0Cq4Xm4VTbZpxIUh4MWvQUR08j359B33CA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEx15UJUIE/5bSitMo+kKcaYKWUKm18e6yP8MZXmQ8Kvi8qDTU9
	+rgrM5dQERdBljVBkQyr0ARsw7ZBH3In/4kZzZxFv9x1OFLRlgILUspIDW+pnsGFwys=
X-Gm-Gg: AZFdTZe+B9s6PqR67bpLo+6+e/BGb+VydyjR60gD8GmhSzdjKfzBuVJDbwsMu600qjl
	sTSIa4XmLMihE3MNZua08J2kTeQ6kUTI8UkLmO6Jp872aFW55M7LmD9E5pzBJBv4Jm/FDRoFynL
	lcirKkxRCKiPW7E8s9MMzdwVmgMa1qHAl9zMuDakngK/z25yb2eqa+mN6+elwtGuyjRGwm3wpzD
	lEomuj3GozkDcDjHuCUE970cOnmk8Yf8Kmz2rrmNK+MR9AdN1wdyUU+b2u337/yZDJkvIy+828b
	XJq11Li/Sux3OkcuS7mBkF8Sy0Hm525aTWRLMQoVsP0086vqCdu2p22+bkSKMfnrGtRzY06bdFI
	hjF2AJLe5EEbRseDS9S/MKQRp/ACJTbIpo53N49oU+Y4Omy5PFG+umlPlxf+MYOStNbR8uX0StJ
	zI3VXUSBjqmoYYsrDnMxCowF2XAkVBYVE+5GnM2KF313CA5h89RTy1yWv1OGqBnzKstwEo0FRPv
	quyztd2kylVy+2yxLp2McLp6NkKVL5D1pA3kFIr46cXvCGI8gbnJDBMLH1gDtYsRTaOs7CViU45
	yTB7Johp4YiJ8kLt/ijWlz9d0NLXeiKjwLi7rb6lqsKTULP2hz+qnmEj3iIx
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr469381875e9.14.1798717480586;
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1194797265e9.8.2026.12.31.03.44.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Message-ID: <5d9f4c22-0cd9-4799-a1d3-e11bd7d93651@linaro.org>
Date: Thu, 31 Dec 2026 11:44:38 +0000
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
Subject: Re: [PATCH 2/9] dt-bindings: media: camss: Add MSM8952 Camss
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
 <h8PbtSc1ZwqtXFtfi0Urwtwkp-9dOnJlofH-DF7_ePMV9aactMVO1c21MpQYFyUs1cSSP1XN8zOlXMMwAgOLFg==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add bindings for qcom,msm8952-camss in order to support the camera
> subsystem for MSM8952.
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
