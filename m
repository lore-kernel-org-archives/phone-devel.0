Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744688;
	b=5rTq+uB+BT0DkfUYe/7m4vkHf9uHDmdGHfz878LmL8+9kur85iH9Uov4KOU0c6UoFLM2
	 F90PWKsPmqZ4QrJaNErqrCzPBsOjhdzc5EHr8m82OO0BvsrVJhQTs+mVn9uQQwyU9zY05
	 g/1bB/D7VuiNXo6e/WSU//BkLBBj1GzI0+OgZF9BnuOvnbo6WuLAu7+HP/YbZPt8dv4F4
	 LhOGwm7PFTShJdWBShs1MlSxp2gC2jDQIBpbLf+djJZck5Y+6mCZSlh65HxQDdUHP74W7
	 CFHaMvkl+khm/u8B+wsgcx8JJzn1i32N4O2mkWtAYB97NECqRcmlFaz4Mz6FsijVE1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744688;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VdMHXxBogqed0wyB1z0UN/saW7OawX07avNNXa4INLY=;
	b=DjOle/frKOq2VUu6aPNExGIeJ8H8hd5b5hdyVWXiZbRgDOIyfoIeq0JiAhfUZNqbRqpN
	 mAoxCGF5HAMqN6SegDynpPc5RWeRhPq1PpCalqsgN8hCk5MMe7rKynvwTM36R7r+8ZC8T
	 fZN6neFaNIYlOPbw8aVVL8BLgJOHvKbdFN2kg68RDIEjDTImBlUFc0xgcDerLKWycrleG
	 3zMzsVpqu8d6dUHb9OsK8LiGH1tylB6Ga7wCxmwoAzLuTj0LvKo3lvNUK13/y73Wfl60D
	 CMjrWUGmPiji37bywm2DxklDhvHq9MlyMoqOIhQ+tYoswAkfL0QbC1Ka8Ozahf1Jhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=qprrzv14;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37307606A333;
	Tue,  8 Dec 2026 15:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37307606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=qprrzv14
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=VdMHXxBogqed0wyB1z0UN/saW7OawX07avNNXa4INLY=; b=qprrzv14ku30tlsMTvq0Wqf4e3
	QwrZO8ykx4VCA0Ve+RcGuh6iCVGRRawEjg/NqBu86xYogUl80Jwk7sajsJ/dgBsFtr64RVSZvc/nv
	4KgC2IB1FUAZQjIoygY6NL6THzAmtST7Akr8HTr11biyan15eCxn6ZyPtK7bghR/02ek=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xaxMo-0000000Es5Q-0ZWs;
	Tue, 08 Dec 2026 18:44:34 +0300
Message-ID: <c614b508-07e5-44dd-8cbb-67cd21aa53a8@minlexx.ru>
Date: Tue, 8 Dec 2026 18:44:33 +0300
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen
 interrupt flags
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-2-14a00d0dba79@minlexx.ru>
 <4100c849-7533-4885-a9e1-12360e132dab@oss.qualcomm.com>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <4100c849-7533-4885-a9e1-12360e132dab@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07.12.2026 15:18, Konrad Dybcio wrote:
> On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
>> Interrupt flags 0x2008 looks like some downstream copy-paste, because
>> generic GPIOLIB code, used by Qualcomm pin controller drivers, ignores
>> flags outside of IRQ_TYPE_SENSE_MASK.  Probably the intention was to
>> pass just 0x8, so IRQ_TYPE_LEVEL_LOW.
>>
>> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
>> ---
> 
> Hm, other DTs generally set EDGE_FALLING
> 
> Konrad

Hmm, I was getting inspiration from 05d84f973d84d ("arm64: dts: qcom:
sm8450-sony-xperia: correct touchscreen interrupt flags") [1] which used
IRQ_TYPE_LEVEL_LOW, and it made sense, because its value is 8, so you
can see how 0x2008 becomes 0x8. If you trust downstream, that is..

Never the less, I've tested IRQ_TYPE_EDGE_FALLING and it works as well.
Which of the two do you prefer?

[1] 
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=05d84f973d84d23e0a249ae5b3f6d7572fdc5e1e

--
Regards,
Alexey Minnekhanov
