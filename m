Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861270;
	b=Gu+VZYYOSqJDcx5ZYp7NVly7qQQ2WcdaOc4kaRf7RlhuDyS6bZRAcduBkRGkS028Eq8i
	 NPAX8cyeyPL5jQn/T/qvKTMj+tBIFiLxe0bxJh+4QMOZvF8jWcGITA9ZoOdM4x2ndfEUJ
	 KHJT+H9bM6CJFEyquLerb+Lnmc7yz3UF2oApvf3KDb7QJQ8xVxoei7b5MLsft/off8CtR
	 4ZRneweuu9SFUZUbojjvdS72NcPjY92ccQNCnpsVVjQ+da9KHiOl8ARyDFPW+KMXlXHbM
	 q86aqq/2cBRCWMTw2t+/vScmBn6dhBSfgdwymIw6IDpMqs0MD/oDditIHE/SphU2OZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
	b=jX9kY5kGMBxVZ6iHdKO9keheG54H8wiRUEtaVEXKkEeFxfHIo7/oRM5zXyQoZd/XyV/x
	 O9NMztejZeyVjBUZz/twxQPW3Y9A5dVQWvYvfasPoWlCMf1eeND4BPxK98dkMKUmjgBT4
	 w1bk9O+NOXyMEBAvY+w1V/lnGUKpAi5U9/wPf7x+2EB/S8mzpvqiMXS/8NQA/oKONzh+o
	 VBJXTnlTcdY0e0nyp8uhy3YwRYExw+g2WtNo5y7G+SmTwgf+MjBZgeYghLYkIxSJmD8t0
	 pdM90p3FO81wPEiLqm4DSvODPH87dsUq3knfZ9tfk3TIka7UTXO6bHESZrJtVmuvRwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzEUMsdy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB214606A334
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB214606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzEUMsdy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUstm1885754
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=; b=U9o5nOkdZ5Pp4oAA
	Nur4ZMj61sfgykR71N01QezABPKdxiDiYe/QvcHUIU2VjQah9b7BItwG2X2NHaS9
	ryDzGthkgCQNLCcIw8s+cmT7n5LCFE1CqayqBeMuiMJ7NvjZ8x8cqX8C+p5B+WG0
	/x/VDy9kzucwtC2Zy46xZ2zNT7S5twsEMtHDRTkpBNL9ZQ4wLRppkCpCxKZqj608
	v58Ji+aogt4eVm0yDz4DAyLCZoQ3NiWqrbkII//RqAygFH0Xw23NHlNcZJmgjlCw
	OIqA2aX7DK3F/fvu8r/gGqsYuyNrIJFDpSB/yTMFtSYTCzCVyBbrGXPeeqNHhJ9+
	gjkh4w==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgws7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:54:27 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so173857e0c.3
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861267; x=1798466067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=OzEUMsdyWJkWAoFcrB5t9kRx5vBouCLTfMQDbUblGOTLCa60OOugaEb8E+T3YZiVfg
         4FM3qleimz8GPdNAXFC8kcMumP3/ZiBXXqX6C22Bb1qhXvxRxCKnFmdvUWYjuSTM8SrO
         XtfeKhBHcx9Lj0iKKpcMBskULIK+xKobkN5cWKSD8UfYuuVMLWPqRXf7rzPfM7uvPLl4
         KyJUb8Ot1idY34fYW3nTKs2elu5+BJlVof9N93bOEX+xj3GehzZXn+xkTUbPopi+WPqY
         KiTD+pwBJy6D9mCs+TE0+j5XWkz+YKkGGwCGISwwKkDD+INpyDvh4mdYPTjJa1RYfFkR
         O1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861267; x=1798466067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=oQg7xmx72ox3ygZpNlikl9Dk2VOXq7JXNatJOTK3F9QaFkpAcxES0JWVjw2aUAKteX
         aeEp9jihWhIh76SXdUmgfmwTbqewZVYv08dnzP4v84nrYkqf7HxXNt+jnXwklsQ/yPgJ
         iEEu8JPfVV6IsAvTmN/qckmfRfyc0i304+0PLx6NrWi9IftLFWhnVlP5Dk6Q2djtivF6
         BWpk3ZH/yOIwrg81pP24k4l2zkPbQwR1AfSBysTC5yw0OjjpejTMl5NTL+0ZqD+A++WZ
         MeESvdyHQsm3Y7+B/FLnRbcKB3U1i+58eIGYTWKSuUP0uDjTuMhnfMi1g/aVyWy8wsG3
         e5rQ==
X-Forwarded-Encrypted: i=1; AL+hErHPKgCe7CW9jRqnuEEuc9YMA9Wc+P9eR+56L8EeWUp8BYL4vlmpPagsnnlpVWBmuzlUdFlSgzM0RNP8hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWitTh9DS7UcNVV62SqaKzHHTIxvMwVjEuA6scpsaLpoC8nIc2
	x09TdWGevQoGs/Z0xo+pn7hRENDT5HU5RxuMTCGlAP5z2zTxgEvksxcNTW8+oisUC873M2ZbxSH
	GTEgRGC3y8ViwR7Z4IBLuFAQ0UlS1buFF66Mu6PtUo9mDjLS38PRA3YMU0/yo1vf+0w==
X-Gm-Gg: AZFdTZe1xzDWlV23fcAx8KuhHEBd3XJrNuAWKP4idKJ+SUpG7yzUXqM/EMW9o+57iqy
	vuhJ5uMuZat+fAqvEB+lPjNcnt4DFi4EBnfpp3rU7daWzOYhVuUuLqfj+DguQe8KkU2Cm1mmGhs
	N70ZKBdAAAOjTxVze/TFwGaBomuzGoa9zPv7c7LRzMWX23g2w7A88u0XOriLFzH4bYaAghOF9pp
	WYW+4pZSYK+hwCG9Zvi1XDxspddPJ4RRqGNxWlfoN7LFT/d/APTmlI6rISfY5lbBkPJAX0Rmwb5
	2XoxF0rNS5gxGvCcc7EtNKgdOY3b0cFaQ2Nz0CQ4jtWuE+f7TWkOiCqX06FcCcyMLpDqlOb6KQu
	D7a29X5VZYu2gzj4P+ymkZXY/ZKNBxL7bcEhKrCt0DzkrwQJ3Oj1AMGHfhNpsQ9bjX3AG0DXuFM
	gCY74suA==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658289e0c.2.1797861267135;
        Mon, 21 Dec 2026 05:54:27 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658252e0c.2.1797861266679;
        Mon, 21 Dec 2026 05:54:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca67esm174012066b.26.2026.12.21.05.54.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:54:25 -0800 (PST)
Message-ID: <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:54:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
 <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b292f93 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6H0WHjuAAAAA:8 a=h8cxa7mbKYcinOmVvBwA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: nD7BxTYU0_Ei6OKBAKpI3a9mpr2tNJsP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/BoaH1kDj5Yx
 B8PFcQjPw+nexdYuZOs3e+gw/feFVNvVo4RV8iGID2nleyLC4Z5n/8Oj6bw3Hzv8zIhZYHoQCWQ
 B5EhbMIHBhc1uuLmZu0xKstlNB+xV1Al4lid9AWMd3wDVpzPC0jiHOzBA8scrEpVlrCisLzQdSY
 ziwfcSqnXnkch45Wwld96X0fz/gQ1QS6WvvKUOAH9V7MJmA1W+XB4MxwAnfF1k8WyYmq/pr0tr0
 d52HKkBwMBnk4ioPfyTdsSVODjDuyrVz+tPFR2LQ0putYYwWev8hwdewbVgsoenNrLt05UYji24
 WM8AaWVfll2FV9vwGScif9f3bkxfKyr2EF6rr1YPk0jGkCFZLbLbELdsc/tCdU5bPoR9w7y7oW8
 MUX0CwumZrsQytxyg8LEzvZuZDBH1I30jZa8y1EHszzeRG+TtBTLU/M9HWqH1ZP4ZbTbl6WaLYv
 pc5AlZoy733oNy192Kg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXx9YxlDIn233l
 cZ9lyjp5Jmfvgk3B6Xo2J+CF/oRhKoLPw1df1Ko03bAqUh9/RGcrpc8pT07kEBS6yZI4GVlWhhq
 bMVqBfZsUDxi0zOZrpGmyt8mO7F7iPk=
X-Proofpoint-GUID: nD7BxTYU0_Ei6OKBAKpI3a9mpr2tNJsP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

On 12/21/26 2:03 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
>> On 12/21/26 1:32 PM, Luca Weiss wrote:
>>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>>>> function 2).
>>>>>
>>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>>> ---
>>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>>  1 file changed, 10 insertions(+)
>>>>>
>>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> index 565752af2204..b846af3f5ec3 100644
>>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>>  			status = "disabled";
>>>>>  		};
>>>>>  
>>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>>> +			compatible = "qcom,spmi-clkdiv";
>>>>> +			reg = <0x5e00>;
>>>>> +			#clock-cells = <1>;
>>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>>> +			clock-names = "xo";
>>>>
>>>> I think we can skip the -names here in bindings
>>>>
>>>>> +			qcom,num-clkdivs = <1>;
>>>>
>>>> This should be a hardware fact (# of instances of this block)
>>>
>>> Are you suggesting to update the bindings and driver? Both are a
>>> requirement by bindings+driver currently.
>>
>> We can surely drop the -names requirement (as it doesn't impact
>> anyone) and use index-based lookup (since there's only one input
>> clk that's trivial)
>>
>> For the other property, it seems like there are no in-tree users
>> of this anyway, so perhaps we should just add another compatible
>> (pmk8350-spmi-clkdiv or what have you) and not require it there.
> 
> Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
> DIV_CLK2 0x5c00), I think it would even be reasonable to have two
> devicetree nodes for it, as it's probably just hardware copy-paste. And
> I'm guessing they're just completely indepent clocks with no need to
> manage two clocks from within the same driver.

Indeed it seems like an exact copy

> Or otherwise have it like the PMIC GPIO driver, a one-line compatible
> entry that defines the number of GPIOs on a given PMIC. We could have
> the same here.

I can't really decide here.. maybe it's 51/49 for separate nodes..
unless someone else has some meaningful argument

> Most PMICs seem to have DIV_CLK1 only also.

Yeah I was surprised to see that too

Konrad
