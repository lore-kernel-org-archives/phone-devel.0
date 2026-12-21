Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856355;
	b=yGuc9t+TOTND+E2lIbCstiSvN9PWLwB6awHdzUIX/pJZ18l0FAmrnuyIjaOrfYyELTiy
	 +FFfvvI43kHUU3JAo6Yr+L243CLz69Dqy37BMA58GfBw4V7bilqbWoaThVSGELM3J5OCf
	 4I9mDHfD+ox8rOfwU7K5oAPyoi82AsK0Qje9pORAzO9Ukku79A5hxdRRGZEgQ2ZBEBzTs
	 JGaV9eAsNzQWvRPd6Yt9CkAi+3QGuVFNfge+gLwxihVosmoEXBautmgSSrst4kzcj919E
	 Hduh6Sq+KvD6FhN/somRLQnMTielzQUoaBgYRU9gYt4e8lJOVHenPkz6WUlMn8+1b9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
	b=ZV9Vl2ct4RFlfwiPK+JENwZS0xuF1NsFYHU8NYxK/PhSryDlOrddOVegtPv3wLD7c7+n
	 bJOoXD1BiNhizVfb1+XqLpMtJVEwUG3LZyDBE6DpGdNW5dPst1nm7b1VVSH22XFQCn6h3
	 ViQFiSHbjLTKWirKBrLFgeMzQ4UD+E8QPgttXi+C6npuT4qg6e4rSBAepfIHAipQaOZyJ
	 jFPXeDN31duCS7j9FYFWg25C/a/Au63kgC/ZmkfFR3Xsy9vVU7EYQc4BQpSJgkXU+bCQU
	 1A9K3c89ktIuMKigdcElEaEMA86agsX9YK8pMB14WU8GyM0Rnbs7YUBeXVwnb3KAemQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Dt/FVnuG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnY73Hww;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF33606A333
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF33606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dt/FVnuG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnY73Hww
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV07u3247028
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=; b=Dt/FVnuG/iup11OU
	hcxrBmu+j7ZWW9p7/nKwftRaG7lDHoq4fY+jMJlaaX9wVolXv1+51DnQff+19NMw
	udlctOjHwPxuuVzFpDNvppGP8nrjNEenzbXBr4kSvWEbLC/xSKLOZmmqOOKCcDgS
	QdVmKfj10/STW+qzPoZzmc46SJdluwZLhhOpMcEsvxwsHh75pdwpP3L0opgzBKE7
	iQbzkuSgt7cJtQGWf4bat4L0bHKmp3vJRQRR8uAhz2XwV5s0RDYWTblF4bFalxj4
	3PogfhwzOtkOJeVgCM2x3duIjHgXiGvvm5ANaqUsz6hIcJma6gvwuARYeKBad+vj
	bKx35Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1897ad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524467e85bso33423385a.2
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 04:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856353; x=1798461153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=WnY73Hww6gSmXV1pBLLRIAnIpjTj4zFWBqar+vm6Trhp63dyhditNkhMnOIIaqkBUp
         /aBv1rJke4jSIfdkvr5YrHnHmuckA5nLHspV9CU9ICIHZFwqcQxluS1kgy3Zcl1McZLV
         8dWj4UiGhal/7Jj/0kgW47mng7SLQZGQG0Dd6fOnTYRdVVtXrgUolV6NypEzGcRFBHZx
         MyV2Qjazur4oX8RU3avA+8ggqvj63+EUO0z0VwwWTNE2UZ143hNRY8XXnbYDQvucvqqX
         rBy1Uz3wdSE7byCK0QiKgVWQteo4ycm5Ic1DmewXh7uegJGpFC9Fidz2GYSW/lA7Vjth
         wYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856353; x=1798461153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=F9VbhaDPSqHknEtT8z2TlRPyp8SDAM7Uc+zmOy0PIKe3Wr4Q8nE95ZfF/hGTEJCROG
         zpp61n9EsE3Gsu9UR1GxxZL+50UsPnj0uaK5uYouuasdPqWkhxyv9+mdpW9aFn5ib+i6
         52QK/mstts+h6msGO6WWotg3U85dRI6xBebq31uKWS4eM7wy6tinyyiquP4sWEySpbLD
         NGSbHIMaqom0KBHYftAnnuC2MK29FNBlEFwEbkXla+HTIb51ig5K3KCxC3hJ7/TJ+Yiw
         loXh5Oj0aW798yunrUtZ+GWEx9dmTqbFr2LWaR0fE2lAhpLCP8dfi2fbCMU4AbBWTGfn
         32+w==
X-Forwarded-Encrypted: i=1; AL+hErFyHwy8fdEv1TcuRh98+Ls9zM0A90eCkbyDf3igf0odwkq8UNFVGRgiEaQxsmB+ML/ooXMXq83h+vh/iA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzDWzwZvqbEpeyuAPiOwDBcXb/kGQReCjvhCHF8xsnBpNOcQiY
	YSOUEzjvLs6mpGd4URMe+ax8X06A0eOhEdivOog4w+gt98/kr2Z7sOc36p0cvBwC3Bw5jGGb0NI
	4VrFZOxQGeJbWLMzI/dvF/R2IT+1Y3UpWQLA/G9AO1feXaOktgtBxjX7DPE/1FPpjSA==
X-Gm-Gg: AZFdTZfInYjHFX6d4jI14g2T37WTFTSbPMODZvA3c/v2yq1zKK9aDQohsT9sdBnNZB5
	W8IJhxD1oJW5+wkwrM+hEHh1EB5J6hTUkpxNrbl8/g+pH6pthcns6LWPb2NIifRZhqhv5K5qQc6
	LGHyUNeimCp1TZlaxVvZNXjTnUcb1lsIXAGWM0NvKF46oSGE3s+1MVvI1akogebIvqU8FAbPVxt
	ketipdS7iHHH/5X+7PjUjifvvGab8K0PL9CvdsPa82A/MjqIVSJP4qqrAEDDh7OQ5xxCak/B2ho
	2+ekrxsbpAaT1g87DOLIazEFAcrWDWpdBVUgmr+Q0MlcQm6T3mtoGYzfnk6bp6QsDESSYKgPdLg
	DdcgPKjt1hNXV5xIJBQ3cEBAaG2WbqoS0IbYX4RHyYfGX3UjdV3AIqEj9yQU9jK2m5XhTaoyfn2
	2C1TU7yQ==
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81145251cf.2.1797856352971;
        Mon, 21 Dec 2026 04:32:32 -0800 (PST)
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81144421cf.2.1797856352338;
        Mon, 21 Dec 2026 04:32:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm172541066b.45.2026.12.21.04.32.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:31 -0800 (PST)
Message-ID: <f5b268dc-f88b-477d-b53d-4ab1d4a94a74@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:32:27 +0100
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
 <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OFrQUNsiF259SGfWSgYpqEkOhUsvBqYE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX2iVxlLXQddkU
 /e62k6TVsGuo4Eo1lj49GP1ONbcmfaGN8zgI/fzeVz0/+0Ga6On3hScB7BD6+V37SVDHaOWXi76
 X5yNMYTvvbF7J7C/mwgT9e2U4A5w18U=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b291c62 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: OFrQUNsiF259SGfWSgYpqEkOhUsvBqYE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXyG9kzmocQ/bu
 TqO2c8qv+0/ytxsgonLTMC++ceGFg6owy9IWb0ZlXu/5P8yn0pp5UfKaOcgRv2IQQOGTGeBbnIZ
 /BonX9fV8XY9ycGGyEYcZEDailOPKT17+JClnfSuV6hgMlt8WAsT091Ps7ToDlPkZ3XB2VxAj1x
 qm+uRyTSK6JA0z/U415U4eBE53G0y7REsdCdSi/iz8LbL9u+Dc17yX7PHTW8P+iXFXU/CMT/NnW
 1hfg9mI03m+WYTSBQAnhO1FN0ACXrZrlsE03+9eviojTcqJ1v94znZd9Wi+qIR6RjooLSqRm44r
 5bhGTQIQD0L+PJ34HR+iL80VWSjTSdzJS0Ieymlt/8PDaJInAjCzmt++9iRodfbIF2mJjXLcU+K
 g65Qiabz2uM3j+Fx+ZLTDZ5se/Jkga+Y2+zSJ+aYjFqY5WK0iuHJyih/2edgxjMkxkmrZajWLgF
 7W0W0IA/nzd9f1H2jiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/21/26 1:31 PM, Konrad Dybcio wrote:
> On 12/21/26 1:29 PM, Konrad Dybcio wrote:
>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>> function 2).
>>>
>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>  1 file changed, 10 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> index 565752af2204..b846af3f5ec3 100644
>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>  			status = "disabled";
>>>  		};
>>>  
>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>> +			compatible = "qcom,spmi-clkdiv";
>>> +			reg = <0x5e00>;
>>> +			#clock-cells = <1>;
>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>> +			clock-names = "xo";
>>
>> I think we can skip the -names here in bindings
>>
>>> +			qcom,num-clkdivs = <1>;
>>
>> This should be a hardware fact (# of instances of this block)
> 
> Or put another way, we could do it like SDAM and have a number of
> node like this, perhaps

Oh, this series doesn't add it.. it's been in tree since 2017,
somehow..

Konrad
