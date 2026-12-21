Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856557;
	b=ZjQe0KzY2EYMZYuEfOJMuZN74B1yVzdUwQBZDWDBAaHgrrwo5YTMTwKSCxVw4lsvxGmh
	 AqWXZeeWzT7u52YQicXPeLVZXOkkZBjJtjPdUjEbP3ZQBEQ3qnx/OFlcVweD0PdMNz4UR
	 gEsvPTve9a0ZTT9UM4AAgChO1GXRp8mpIxxD81bai3HY6QLgzw+NTQJLUsJvGia2BDQrK
	 fma8Gy/LdQV3S8c5H/3x2Su/VLYCGZjjAw55u+QcJwUOxtvD8wp6BVF1qG+BrCXe2mdcr
	 XVHndxnGOE0XAD26b/R7c4GFHnc71setxA9JNaH44Fu8IUjwOZVLCRlxrVlHYkMvzrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
	b=TupSmPEBnCj2E4WDlx1aN5ZwbiaIJb26T51s7bTkx9pTMXwQffC4j3d+lGjusPJVQDE6
	 1dRDZRvOvKE3O16M+5cjWnmPo4lJYHCKiZ/s8L/4udqgcaI/TVXV6sgp3CZ/RMY5jcFbQ
	 ThEzdK/EjcILD5UmOvPu/FHx8/cNcKKWmM1AoQwi009s7bGCdlIhafumaHCuM/fNB4xpC
	 Q4bRAoRocgkuPLb13YyY0ch+wUiGDEh5FBdN4bl14Cn7JT2qYt75NPcNFrvhMxIaWKbmj
	 YQ9XvjkjxkDTdIdLCSWMCjNRwjUHE3iWBSqB+hihDahA0O05OLAZRrWxb2AqIm8+FkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NJUsPn/F";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hppA20BG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166D9606A333
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166D9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJUsPn/F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hppA20BG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV6rY1289315
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=; b=NJUsPn/FOhFPauOM
	sO9mglGq7sbEgxC0Y9gPreGazAYwpfzBKbA67mwwYevBGzAFB+LJeThF1HuvCX/5
	dANGHfbKNfYhi8mbwCEf9SsOtR6WFeBnyPWEUuMPlVH49CMVjJSb3kyH6C0FsF3/
	oUBeoQckKbUtRK9MSwiscYsp8/elreIephFBoPgSej0ncoZ+PL4wvO49qFOGrMOi
	gYjNgT3ykYHzFBhG3f4bgsTbC06S0TNK8z85JA993iR6Tq59PluRie1ilxSougPy
	Tw3mTxTxeXeC5L3/laYNXd+vQ4+x2gAXmrbr2Ruy5Q8TyOL47Rs4EP97SF09F5Ac
	jrr68Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8s3q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1dba327ecso40724e0c.1
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 04:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856554; x=1798461354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
        b=hppA20BGacAuV9NVBXlRlckiADzs7zHz2/yhEMKX+aauxuGn6gcwG1jZGQFXIGtDlZ
         zssGsGd+Buky51m285USHICZ4bzt/AKIClp32GdTmedyrtGeymO+IC29AKCF1REzdn3r
         dLs+YKZ7nddwbJSvfx90NcDiKzoigx2gDhCK6iALhT7wFzklFrkXkXzo1/z7/2dYtGSB
         RSvRPLYJGpox+YmsUSqJb5rXDaQ1MYFHriYiXVMg+xTs6jTUIQefrWkwNspxKv/H44v1
         RUhkWipgYP+kALTIXgzTMbJJVqAnAiqhO7IgyZz4O1CCp4JK2DMQmiRKlCwwFBmP3A1b
         +1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856554; x=1798461354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
        b=UhiN8rBLiruhZ5xwuAvro63rZFT9/HjBQiuufCb0MgSQvT4fsDkUSeOLwtX7R7S69o
         aL3g/g1xxoepdUnWXxn74nT3hzg9LJHsh+iroxEDSst29J8PWsb87p6DMLBCYc2OEjYS
         5AjBDDOaAtSCBxMwkGxje/SjilwUGQl444gdSXry2S63fBCgRn6aUEtMxgOk5UYpU+Gh
         URstU7l/pMB1wOk90iniGmAESF8ruclU3gwdTnmTEsmLpbhasRfUZzA+rJDjKhbevio9
         Ch5tR0bwiax5qRokhZs/p+CZu46uizT4cNoOGvt8mhStPPs8YNqJiBg+2gTpjQlti+g2
         fq2Q==
X-Forwarded-Encrypted: i=1; AL+hErEGUJGHI85tKFK0PPpxyqhRF8KbfVAbypScS+ca9yk+VaIzFKiuUlgZZj48/fDUFy4mRnuzPXmfg1bPSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE52ea24UznWKFcjyru6yHt7tpSpUdHPvTlsYLJ0nnqDb5jRBfE
	QlCtdJlK+gpPEn6GHArZFu6eSijquoLTynjZGjWIZm95LKIUnxNOc7o8W4bFlOqGgUORk5vGyxe
	0bNx2tAtD8LplR8uuO1CRKjc3mykucS3M7qbK8gee6hm+ajDWRDXpM94niM7uJva+9g==
X-Gm-Gg: AZFdTZciOMZnS8mDJusYZITY867E1P4sqoB0ElIJtZBfO7MDXrShkEBNlILDn6LAOkB
	vuPfc+wXeV07fFRVc90Sr4urd1GqKrFSBdd2vu9lzuuIzgZlJ0pkNX/SX4Zy9MW8brz7uOL9BDZ
	RiIdt960YM7Zr4paBwvutg2NZIyKFPfBL4FQRKYTm7jJYy7QvodGSer7/0NrvV97EimnM0+jxVg
	IQCq9s763vWl+UTGzu/6a6BkELy1NnKE1OZJ+jLy6FrIMab4DFwJLLJ2evp/+w8EkZPLCJ7x/z3
	b7qu3tLR79Urz5ngFDWxd3MnueYKuZ9i78UHtRf3lkRh5Z2kFQpHlegT04l3viRCMrq1f11hdt3
	26CbPhfFm5w5Oy4IGIyIQDAdSxi/K71fEzE97jRVdwKnblQLsLzEv9U3ScQQiKTspWMjG47nbED
	Eqiu28ng==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1626193e0c.4.1797856554162;
        Mon, 21 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1626161e0c.4.1797856553709;
        Mon, 21 Dec 2026 04:35:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm168416566b.81.2026.12.21.04.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:35:52 -0800 (PST)
Message-ID: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:35:48 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX1DgbpgscJnpV
 sb9K24ShPbU5XsWyrih2H+0nhF+FTz0uehUSia5JPgbyU2kwGX7yK/iSJHuMi418HfLEf0jPKZ0
 swWn/tq4FhRYoSqXtRlcWKvfsFTw3os=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b291d2b cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: bPFQQ7O5KDnClOn7gzW_Z6YhTJWVEbYa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX67QLE2L88+mP
 LAOZ0WhLGFdv4oy2Sts4LopvEL9T8S9pgE+HbK3EQrx3xDsu58PbjAgZEC91gyE7EtijwJWof0f
 r5WJsD4Jx5zZpzG91Y9VceKJNLJk1Qc72kBx72eathRcYvNjk9fTn4xVVJJ7hct8yZECTYEQxrf
 ijg0nTsR4vDsHnT9Te/H6KSHiTVk84YmxG83HLFgvdjwIzJBEl9a+ArxZfPnBQ64ZDPl7OXQ/UK
 4UpxpDcQkSUKpTPOQVl+Yo75eW0FXmRGs7nzLCSX+foqVN+NTxZHTkhklVR+hLC90LQhneKM3DW
 p0kWFznclDp8RvzRHaPXVDnpdExeCE8QFLG9Vqabu4Xed/td9xX/FzswSCo3wLXZLXXpKA/ebb+
 qRGn7flNt3VhSWFN9vXykeyx5HVoY8NMBSuHaz0D7BFruKePsNN2TlBPiAO6GNEBqi7t8hv0Zy4
 /5FALYVDEagGw4x5xgA==
X-Proofpoint-ORIG-GUID: bPFQQ7O5KDnClOn7gzW_Z6YhTJWVEbYa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/21/26 1:32 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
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
> Are you suggesting to update the bindings and driver? Both are a
> requirement by bindings+driver currently.

We can surely drop the -names requirement (as it doesn't impact
anyone) and use index-based lookup (since there's only one input
clk that's trivial)

For the other property, it seems like there are no in-tree users
of this anyway, so perhaps we should just add another compatible
(pmk8350-spmi-clkdiv or what have you) and not require it there.

We can then probably drop the generic compatible given it was
never exercised.. Krzysztof?

Konrad
