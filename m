Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920384;
	b=ehMLzQJQCBQFcjYJMRZVZXBodO8I/yv8tgi0+g1Qk5elZiOYUNJcb+zCDI3LTmgxdsGB
	 G3psEhnbx835ag84ohZAXTH3jmzw3SBDfwqmrl8EujLxdJWvdgdKUYoCqjVZD8BIs4e8H
	 Dw1KM4wr6DGLk2QqVW0xRfWVr+8UkTMgqwhzf+6jFCnttklNHCMvsY7+jW1E0CrOHW8hM
	 fWqyg6LCNyxEu07cYDxQsz+KWCVBZSnSPMt82g9UI37AYKalGWFsk+1A3HmqX+HLSrs82
	 LiYOj2dQmAsp4sL09UFK0yD2x0vHfAEeCqtajEtWofkisaNCBeOp7RBQ6tISGiwTjYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
	b=5nro4Ek0V1dTgoN9GzWD0Q652HeUYlZQXGf2O1PPx2W+MzBM0HDCvfFJ4sdfhVexb38+
	 KuHnK6mapFgiAF6u0kIOg38Umdz06yV8yB98whT33MqxrD9908mzTYnhN4taZHsSZI9bf
	 OZSXvIRTmcCfnun+3Ql4cNKp6/E/057p1OI+xudkk3tDetP5k8U9A4QET6PchYJQegKU4
	 bzbctvJ35/6VZpmAteFLim2SXNjs5Ub72j8KL5X0hu8P0bOe2Fn5ybb3EwLhzdRsmdB/R
	 iyE3o9hxmAVaNov7NC1z8gNV4LG2kn9l7JdXqW+aE4EARRlYGJlRPyvRFxUimTCEq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxCHCpS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22rPNPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F67606A327
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 16:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F67606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxCHCpS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22rPNPy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD5GXh3749867
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 16:33:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=; b=dxCHCpS5D1MjeV5y
	Y6hOS1xJ+jkiqSRYCNY+OA9b2ZhyxROygXpctW0JZ8F185i8ApANXjJE2oiVTZF+
	wAfa7lrAKGnr25/xe0/UnAH8QWxSrQcY0Tzy7gIOpyrfNQN5JW/FI9XqKasb2nA/
	091bvDYZqWsxHIlX9Am4uZhm5z0t7j1+FFNBP8411tgggWdaEOYqVQoFbJbR3pOf
	JeMa3vVY6fr/YEBVGqhA3gCGYGwb83hdJa2nwdCd4gT7S9NF7DL3AUl/lDmtjfF/
	chPUjqz9k8azqvlz2/JzUxG/KJ/xXofhY6tNabdFDmLfqsjcCjE4wxX7T81jG6Qx
	NSMJyg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpjavc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 16:33:02 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0120adf7bso154753e0c.1
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 08:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796920382; x=1797525182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
        b=I22rPNPybQgamJh2mKXNXujGGnPXpThuSAo1WrGio4FT7dQcCGPQOix9NfxTAljYIa
         luqqPpkvbOf5JvGb8b+CuwrYripdkrvVJ6C7X3iJf0k1ZIr2c9tgKqffc6NvvH8+P6lV
         JleZsi17IPBJPMNhlUkc/fa3CCOP5aRhh9+qThgKOTvtpFnqRe29TpFAvNmL2HBTqg6R
         bRSdaXJeHwj3YvmWPkhT0kr0LGApVXg8sSe7KP5Kupqo5FnBJ5wePiBSp4dlHcUidT3s
         U7K+cyEzNLWCkwL14S6cowLBHgV16y2yaPGIqwIS6C7v9YqMIa3OdiQZegsqtn4OYNnE
         U13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920382; x=1797525182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
        b=tzzpQ6rOY6SFJh/ZYUkYSWbWjjgl3RixQACuxbIgobguuCFfgUBO08N03jIk1BoaUP
         K+ojKHxJvr5mxRZzasXUaMgV8d+dVn03YO4ATg8f6uDOMhwCcpPXaqaIQIkTa8us3QdC
         dni9yvItjAVrNmbWPTGsdId3MANb/k3wAryHRsmyC3Etgy1VVcle2eRoUrTNWN1ADCSs
         KxjKSVcHSyI0jFAt5g6ZI02ncljrPwg2u9DM9YT5yoaiK6XEkeeaD8lN0BAOraR2eC8F
         4UqX5fShn2TFb8S7PAYHENoCcty9MGp5PHiV5blYY11szM935HognL8eQJEmJ4w+SUPa
         04Pg==
X-Forwarded-Encrypted: i=1; AL+hErEmeJl8ePlHDWftS09VqXgkOU+djaZM7XPZBLRsOhIO2P2MKMYRQv2saEMWmdQDcc2wTt/tX6CgTxuzJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uENhvZ4d/CCgETwtUERVLT3FczKQMhHt+QkBJrJsyZQsMnAne4j
	zyjHhj241exyQPCZ4VXtu86xA5DG17YXky7LUWD27XlL05HS4W/XrVexaZT4pfqasSeoQxhu/3/
	idtvUGFTZie630CVIHmdix00XLVkr+szCO/1windkfMbLcxJme+T6z5Adg11IOPINtg==
X-Gm-Gg: AZFdTZdkQaZZE2ml6kZkwZYwJ2kivLNvlbmBiXoY/UOrSbaIlgn1/cP8XzaBC1D+y7Q
	24jDHPDyv1I7koaZc3b+wUXg24ATRxfnuvCakOR6jDDQ9mdNtmHKfQsULI5VnTo1v4boT7d+0zQ
	VdTSoJ/B2yzYucL6DjbdO7rkNzJm8T18bLZtJr6nOCkBSgsCGDOLMCVeC6MwrqrhQMWJores9Q0
	G4xBQ1cfOXgcsbqU+s6MRZHU5UHqZPdFoHX+VhDWT0JZgszn6cPnQEntI3hzMPjMdztBZnFNO4L
	riGYihpwxlgScK176y0BTI+Ml/Gpge3V25vBBU4aewc0yUvBza4vt+fs+DLfuLZswALH1fhVJCA
	hvvrNuViLSVBtT4aqs4LeeH62WVNLNrdUsyFB03aqXLn2U4Lw/uojrbNgjoK3OEI4TCdeDAU=
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3770128137.0.1796920381980;
        Thu, 10 Dec 2026 08:33:01 -0800 (PST)
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3770041137.0.1796920381038;
        Thu, 10 Dec 2026 08:33:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm5674a12.15.2026.12.10.08.32.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:32:59 -0800 (PST)
Message-ID: <5c997b78-d50a-4452-856c-ec232f2a9d92@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:32:56 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Xiaomi Mi 8 family
 compatibles
To: David Heidelberg <david@ixit.cz>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20260915-dipper-v2-0-cbade54919ee@ixit.cz>
 <20260915-dipper-v2-1-cbade54919ee@ixit.cz>
 <20260917-heavenly-weasel-of-criticism-1add6b@quoll>
 <b324f0b8-0875-457f-936c-89b858d082fa@ixit.cz>
 <0fd3e0a5-33f7-4bc6-9146-dcaf035c3ef5@kernel.org>
 <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
 <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
 <e5349413-8d9e-4675-8932-d874937c1e53@ixit.cz>
 <cddfdf41-0590-48d6-b424-6e978b03e6da@oss.qualcomm.com>
 <f6207128-6cfe-464d-a2d5-5af42ad24e3f@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f6207128-6cfe-464d-a2d5-5af42ad24e3f@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX/ItNmIDfat6E
 s06REWEB4ixctUdS3zcbbqiO7XK+e1hI0KZfBqE9WvXpu1Ie4YA31jO5k5vaKsi6aw+YCgh8R+R
 R63TODzDRvB5qtR1qtJEJhL/hmVne+A1jPS9iq89+cp4pEafUvUDF1V5lTWRNPoD/xSxkB48oLz
 6GllgIIP2QUDmAf0MqUPNAHec/BZEWP+MS0LNtNuzBbs1KE4rsC59gR0p3OHoBSRgKzuyaMhnEl
 wAAAm9jUx+sMzO93/H7qg0mvNfAcUnbBUdlclfiR6ju1BEqP+VWHxpwMDUxyD1xwpH+bdjy0Pwl
 fxm1ZdCAtGANJJiZCK+a3fejcbgxBSrvg/JVO4lnX1Xyufx97YLFc3aB/oV6tcXgGR5ypmEISxc
 nwPW2HG618CcPsYICDffl8L4Q1YzryRPxgFdBkhFsmRJEPH058EFX6WMzHq7pXqh14RfiNgZRXA
 24rcMhqtXR26zfxNbdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX6NhU7QreoN+c
 i+GgGGIcu1lbICJloU9gCrvLuuefh19+YeFs0wTuxYWWFfHuMrbaZV9bUsprYE4IuogwSQ4gpSK
 5HJTHqQIc3HchGQolCghkCNCXyRMMss=
X-Proofpoint-ORIG-GUID: dpPP92EUjlBas6i98ZoWLBEuT7J2rstO
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ad43f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=A79u8XSGfmBFf3qZagAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: dpPP92EUjlBas6i98ZoWLBEuT7J2rstO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/10/26 5:07 PM, David Heidelberg wrote:
> On 10/12/2026 16:37, Konrad Dybcio wrote:
>> On 12/9/26 10:53 PM, David Heidelberg wrote:
>>> On 09/12/2026 15:13, Konrad Dybcio wrote:
>>>> On 11/25/26 8:38 PM, David Heidelberg wrote:
>>>>> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>>>>>> On 17/09/2026 12:25, David Heidelberg wrote:
>>>>
>>>> [...]
>>>>
>>>>> The change would be such as:
>>>>>
>>>>>          - description: Xiaomi Mi 8 family
>>>>>            items:
>>>>>              - enum:
>>>>>                  - xiaomi,dipper
>>>>>                  - xiaomi,equuleus
>>>>>                  - xiaomi,ursa
>>>>> -          - const: xiaomi,dipper-common
>>>>> +          - const: xiaomi,mi8-family
>>>>>              - const: qcom,sdm845
>>>>>
>>>>>
>>>>> The files like (because the dipper doesn't imply shared base):
>>>>>
>>>>> -#include "sdm845-xiaomi-dipper-common.dtsi"
>>>>> +#include "sdm845-xiaomi-mi8-common.dtsi"
>>>>>
>>>>> firmwares would be:
>>>>>
>>>>> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
>>>>> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
>>>>>
>>>>> but for specific devices inside dipper/equuleus/ursa.
>>>>>
>>>>> Would be that reasonable from your POV?
>>>>
>>>> Why do you need to show this lineage in the compatible string in
>>>> the first place?
>>>
>>> Heya,
>>>
>>> I would say for userspace, e.g. mostly the middle name (e.g. xiaomi,mi8-family) is here to relief userspace from listing 3 codenames for almost identical phones (maybe some fancy fine-tuning of haptics, firmwares interaction etc.)
>>
>> But one of them has a 3D IR camera, and others don't
>>
>> What if one of them has a different fancy-tune of haptics, firmware
>> interaction etc.?
> 
> Not saying impossible, it depends I guess. I'm fine with adding the middle compatible only when explicitly needed for something.
> 
>>
>> I think it's a pointless exercise to be frank
>>
>>> The facts:
>>> 1. all sdm845 using Android codenames (thus introduce one or two different doesn't make that much sense IMHO)
>>> 2. I would prefer product market names (thou maybe for new generations of devices? but only when it will be enforced for the majority of devices)
>>
>> I think codenames make more sense for the individual devices. As
>> stated above, I also think that the family codename is an
>> attractively-looking tech debt
>>
>> i.e. I would just expect:
>>
>> - enum:
>>      - xiaomi,dipper
>>      - xiaomi,equuleus
>>      - xiaomi,ursa
>> - const: qcom,sdm845
> 
> I'm fine with that.
> 
> So I would propose the main (shared) firmware folder would be Xiaomi/dipper in that case as usual? I guess people would expect it's going to be.

Might be. But do check if the MBNs are actually identical. If
some but not all match, you can create unique subdirs and add
symlinks to the binaries themselves

Konrad
