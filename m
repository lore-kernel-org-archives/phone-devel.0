Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213074;
	b=u0oyIy4JudbdfR3McPXM5UBXpH37Wj5SBWesIZSl22CeITs6zwSd4GQRe1Sj8UPvX3gI
	 JAOoyJKbP498/XSeICTBLweVNINTJI+JvVbwKai/l9QYNe0drMktkbO9jj/DCJk2Nf1Y9
	 zrUnj9it8VZ8ByD98W9Kn+YjWfllfq5vXKsnnrXTvU7NVsau025s+jY7p3UCiFz9UPBoO
	 VRY1faGgidYVETxNE1h1HUWnY5vK2euvUnZKdqwx7Lxqs5eQdkTDOt0Lg/u5YBI4KUEiN
	 JPAdSYOSTT3AzDCrcZ775Tw5lhvGhICbMvmME3Yp8J4buWonQtfkI0gEklnkBf7iK+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WpBifcBWludrpwpfH6HJ31FF3niiNLp2/1tWRo02fF0=;
	b=ehLjQdt3fi8RDC3LjU8gy1gFB7s6evFUNyVL7MDWO+LiLoJd3107ppJHqMDtYqztlYxG
	 OOXUlEUtiTjmHZHN5dyGtUq+1idOcDNx43tq/Ko97WxUp/ClFIjaIlN9ZQzYCrXH7E+Xu
	 9PmomQFxE5GwLG8UVnM7kbjJQNYeAK7Sbe4m1Q1HFtGb6NwfDR+9MLnpMwBAlatZD41CH
	 WsKMudr1FyILsoaIF6tRtttoK1UcmFUrcL5T5H9VFHpaU38z6vbqz3VBC2VmmC7g+MaVT
	 CbU7Q572ZNN1FnH1HBote13cc91VADfpMfb/BpU21DikmWEYT9QFjgrpHGj1QJO61SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrB6yvYX;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860F1606A31A
	for <phone-devel@vger.kernel.org>; Wed,  2 Dec 2026 12:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrB6yvYX
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5126505cb3so1754553566b.0
        for <phone-devel@vger.kernel.org>; Wed, 02 Dec 2026 04:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213073; x=1796817873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpBifcBWludrpwpfH6HJ31FF3niiNLp2/1tWRo02fF0=;
        b=NrB6yvYXiwOUaJmclIpZvsYoiH8x+u698owbqR68RYp2tw41VvNXB23wFyCOIfvCaS
         jC/NznutUHEGYf8ZZOEMyyQiCAKS6ke+OM2tyQp6yqiluryyUgMRbznXgBLdpjK+sHwG
         oKGK6Bgr4XRLEFgxXsOICC5KGW7u6rx/iLXwdrZYkMkkY8PhVHqXklK5dOWo8vqJCN/c
         Vq72ZFm4IAwbV1F/GZyja9Dbq+SfxQ/zHAmtX8imuHjHqwyHFS7AkEszzkyeMi2gfYxD
         AWDCDUhmamjKl4p8ciZk3QvXngNjb3GAVxD5iCuQYYq/jXqvDnDpopdUbssvJ7KA8UeB
         WDAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213073; x=1796817873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpBifcBWludrpwpfH6HJ31FF3niiNLp2/1tWRo02fF0=;
        b=EzJTauzGq8Hs3SXE99IRpI0KwRNVtYRVLfKCp5xIgPfKsu6+5FvElS529YdCr13/7S
         k/QZDX5NFGuZUi6mXcnY+YKa05ChlzojK44ic3mD5H/JgPbDgOFkiSWKe8qOwVqwOl7s
         i45vGtaOzS5ZDUrpSybAlEWjxOGCbSBPZt+zhq+LUbkBdZvpl8HayYgHxM4piHMKziOl
         x4LJz6hBTt1vi+iMv+I1QqFUHbgl0JgZfZeeYyxmuMC1jPkDC7fDvibwXuLWK13sWGPj
         5WrjElg1qtm5GwqukrzxpxS/S47wgNucmn4CFCr1//MonNIH1Hb3AZ30AmxfeNe2UUKz
         rgwg==
X-Forwarded-Encrypted: i=1; AL+hErFpriVb3OUJMk1OWvc/QvMVu104Gjzr0ksD2nylDIcUumk15kMQBs81uCpHTgOAt8OihTg/QCvFBV87yg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+7ajTBSHQaIzMlzuQcvRkzLHSiIJIk0TkUaOhm4X6H49bYC/8f
	DoGW8ZblEzMy4Wy64Yx5LFW074eCrKeM2vqcia83ZKH6a0gbXWl5E8Bs
X-Gm-Gg: AZFdTZepVVBO1Eix3O0UsfRhJKQXna2lxJf/XbAHuJvZzGkhbRC9votxBznZ4yU/9XR
	CGW+GTSyTIvEEP904azdV9AAmPuUS4zTIOnwt/fC3Jm+bIeYk1kio1JkgDnwqs4LQFVr/zVzfK5
	TS8H0jb3X46BCCmaQUSAi8vJ/PA3ndbTuUkJ3XAB1jwqXL2Kp7Pa701GIvc7vZIhL4pCbf+JAEE
	u0mTGFHXxILi/vNNDRA5GxflEY8C9WHiRGU8Gnsr84J7iN37Q8wSpdokVc5zwNDkliVCgwhM0DO
	eH9wk0HGDVi9uYoVAVDRN1XHlA19LcVINb8MJs68ADh24zUXFGwAQDqS72xwd/0KhtS5A3FbrOH
	yXaXJSr6Z1MHLm4B8sf8ToqoQdd6aJKfY47/OdwKg0qQMIEWdo15aZ5L+x8g2ilCgidRk3FUO5d
	Qg46zJXXzEub/9MptABwX9skWlwadkzYMHrzWh0oPiaZ1fYf2e0Ql0enlNb/3+50fiSiCWFg0LD
	JSMWfRpR8l19cke7oyqExC2/X1MyzhJfESgU7VUfnNPxnNhSGH/OsFDYhFWX0OtGrNsHiJnf8lw
	d+s0ZUb1UqiKXB95iAsmUMu742nwxcxEoQs6k9mnl1tBI3YYz20=
X-Received: by 2002:a17:907:c612:20b0:c51:2583:78b9 with SMTP id a640c23a62f3a-c513ab477e2mr2320139366b.34.1796213072770;
        Wed, 02 Dec 2026 04:04:32 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1330896666b.53.2026.12.02.04.04.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:04:32 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <354e99d1-da3b-4ce8-a52a-aaa4db41cd62@gmail.com>
Date: Wed, 2 Dec 2026 14:04:31 +0200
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Erikas Bitovtas <erikas99876@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
 <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
Content-Language: en-US
From: Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/30/26 13:01, Konrad Dybcio wrote:
> On 11/23/26 2:02 PM, Erikas Bitovtas wrote:
>> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
>> which includes a fuel gauge as one of its features. Enable GPI DMA and
>> I2C controllers, add battery bindings and enable the interface PMIC fuel
>> gauge.
>>

[---snip---]

>> +&battery {
>> +	charge-full-design-microamp-hours = <4500000>;
> 
> This binding:
> 
> Documentation/devicetree/bindings/power/supply/battery.yaml
> 
> accepts a million properties. Does your downstream tree give you
> data for any of them?
> 
> Konrad

Hello Konrad,

Samsung has its own bindings for describing battery which are different
from batterydata:
https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/lineage-24.0/arch/arm64/boot/dts/samsung/drivers/atoll-sec-a72q-battery-common.dtsi
trickle-charge-current-microamp can be taken from
battery,low_temp_topoff and constant-charge-current-max-microamp from
battery,max_charging_current.
There are probably more, but I'm not sure.

Respectfully,
Erikas Bitovtas
