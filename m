Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917207;
	b=hF/ZtfY0y+qUtbTbvKNT7FHJQPcUn5MuhzBToEnHLnL6B+jLpqqU8VDBlwcMfGVLytQY
	 UBzANHQUSKt52rzj/FL+j4UDy2991G7BjjDh2h+RFarIDUp5NHrhaBycIDGglb4eWTg7m
	 Nf7Dxml2SE2KJMHxiITwHKwAAjfrjHks7Dw1c/CoBLwYq4FoZ6Jf6BYvHLpODp0trssoT
	 hYaNfkPRfpthdr92niW+cbaj3TOdPsDGYa4i7YrrZvYobDAp5xqoqYIeVFDR5TlnhkF0I
	 HIdb1kQ/MMM/GWfesSJfvPOIjFYfHIXxYnrGD/hc81ZDyoq3M9WNvXasXlPAJE73SIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
	b=qkKJtOcWap1DsBm2VeCmYKotMbJrI+J9GMMyxEvfo6BWnVfsRU/IY+UNy0d8tumsOPRZ
	 tomYFUV6mB00H84tUOwi8Z+Fp2Zq2jRS9jgtkgf/eNMB/WT1gWz3IR/Ar6MMwd0nynlmZ
	 Qgg9OQR98qZDrhqNRDH60I8z3tj9PyoWmEF4ybyazsK6lYPy0bd7fetUlhcR/3G1hNFWD
	 xmVx0z22wLoSMF/TbpyXDgYjiZJ7pLxN0HYyXG983co3z7JWWYynUXLh1Dgxr6Hsc8vb7
	 8EW5elZWg1m9aE8la++k7gzk4n2Ff4L1P5GsYD4/o5g6LuoA/mp8jEF9AcYZdpINsGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmoKS2pB;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3863560A2606
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3863560A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmoKS2pB
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3378747a12.1
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917206; x=1797522006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
        b=vmoKS2pB78tETAF1sGwJH/FgzBKfXzq6Z9FYcFWh7HlASAdonKP2aLoujOj4Mw5HsO
         L4BQoDeUaA6OHPs4TeZ1mgNvHSTjNBBoNBwqerTypcEdsbbdmF3eYa+fjb8jo5eIQ3X2
         E/yeWG+diXmaFDB8AqFdjpdnh6WRYgnwUdhAJikaK7272QkDpNXiVCHBPmqm0boQgLYj
         FvECVRvCZQdnFaqiby2D/0lr+vSACp+ioek/q4eEBygGERiEotdfpcqIgC1Nvvsk01RI
         c2QIcHmrfEJQIG1CPvag6hRB3fzVwZWTQpxZAzocVuPErGpqm1GjB8HJ2JwROUJx5PeE
         5luw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917206; x=1797522006;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
        b=ROSu3e0OAluHIVMebh2qcXwhFjPCHOpzBHGwsHIMKzDmhvBi/2/E7SfTDYOmUtpZsY
         xxmPMJ4uXaE6ORvucGPGhKpR7xH9qq6rJycxKWji0MtAPhql81WyHqD81hH/7w726t4d
         L09Mw+ofWOFad+gUTGXfUs1gWDIHuioAtf1rIE/b0sAIJVjcG6J/GqWVI3tqTXYydLIX
         hfzPcMMNCJFPC17U9sBnsOaaX0rzWF+DrA7fw2wTm1HBlOetWLlNSVDpf+ivoGlOpYGK
         PdqVCa9iIjgIs9RGhEf1JBcGNNBEUlsEEZvk+JXheQ5SKQ/INGNX+I/wIHBYMGDC4ZQD
         iH8A==
X-Forwarded-Encrypted: i=1; AL+hErHE6aKetvdwFtK64q7YTQC3pHthZeIBvnx9VnI8x6ObXxotQ+2gDbWvCMcNZMreAKPw33O8aHOSUZEukQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFm6m0UiQq5dalS798ERcfPF8/L2UFMEW7fWx4fyXG6RtEKEx0C
	8F4PgzmToEEgsGUmcDY6uDaUh4NtNxruECnUgUBBGYjHdeNXvGlZtM+v
X-Gm-Gg: AZFdTZcwwSGzEXO4TbSTVDWTbGQpYOuPag16O+tzsvWgc2/Rqc/tsrN7uKGGGQbYkk4
	kARyb72t8c3fzBQ1rlxQqwiyyKb65TsNQrbbmdD0Nr9JnsjUjY3SrYHIUxY7zaNSRB51PTF2V+y
	+eAuBauf6lyxiBUG8WVzxcixzlI8pmjlQoLT6qfTaH5an3iU9db/VlwSTTuUcdEeZYU+/TdbVGD
	pq4Mju5KqWLvc/KPxgqq8S1Ri3/eQ5JKSeZuhu/dVUbAWMCdY6XkPs6DE/uh8+rdCJkqU6SwxFT
	JswzuBNAVIoCpt+/25ke7htCq+I6lvuKF0DSZXIEXReMRcVHo0XeCfkvSGWNu0/Lr9exjHFQCqP
	clcISe8SMb95huItkDZ8EgvXMW1V+BbBHsnWokDF1dqcZGsDKc+kepLW7bMEWCaiSty51h2eVRB
	vzFVYhuZYQsdUwPcoaasRSURWDSRLzRu/BbHZJ7lBFuOExB1SsfJQ6itPoBb/UY+edzZHi8M+Dv
	OnUN+iEtKRfHKhn6Q25pZOcIazuZ3PColk8Tiw8sQbBR/rivExKWUUJKKg0jkca1hZapR4emJ6K
	Z/3QQP3a7zaM1nf5FR9LEuF7vP93mNWdRMujkKypPj/s6uD5w1QjsclPaXCxtA==
X-Received: by 2002:a05:6402:1c1c:b0:6bb:1354:220f with SMTP id 4fb4d7f45d1cf-6be65e577c8mr3347296a12.36.1796917205458;
        Thu, 10 Dec 2026 07:40:05 -0800 (PST)
Received: from [10.243.153.52] (m-37-0-165-148.cust.tele2.lt. [37.0.165.148])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665c58fsm1810193a12.22.2026.12.10.07.40.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:40:05 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <1c9643b4-b5fc-4bc9-acdd-709358162375@gmail.com>
Date: Thu, 10 Dec 2026 17:40:02 +0200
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
Subject: Re: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Erikas Bitovtas <erikas99876@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
 <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
From: Erikas Bitovtas <xerikasxx@gmail.com>
Content-Language: en-US
In-Reply-To: <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 17:33, Konrad Dybcio wrote:
> On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
>> From: Vitalii Skorkin <nikroksm@mail.ru>
>>
>> Mark SC7180 as non-secure so user can run arbitrary programs in
>> non-secure contexts on it.
> 
> Have you tested that to work?
> 
> Konrad
I tested hexagonrpcd on Samsung Galaxy A72. Light and orientation report
correctly. The proximity sensor is virtual and doesn't seem to be reported.
I tried pointing the daemon to /dev/fastrpc-adsp-secure instead - didn't
work.
