Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856288;
	b=ehTk9phvZRvMcYNRNrtJKZ5kA8iJUk2dviDf8omOvhXBGLfXXHOwc8FpGBD5ia7plrEH
	 WVmb+NKR4SqjD5gbjfLa0IccC1mpfaY+vuiYTYIF6KrG64/I3OeqizKLTjWSKnniRiG4i
	 OraSO+L9EO3WOicmi45olBYs0TXFHq8s2vhwxpBi5uetzZcO4HtqAkL68vA1oPUwwESER
	 Sd3iAxE5S83dvIkM0RszOWxH5/TnzNiT0tthlca7P+C/bxyx7/UXejhq1XTlCUz8CBF8S
	 nCdFCEierV9npNpf3PULLBt1lBnLpIja7CtD6jUbOGM6VvsuvljR97RvY6RzvREFwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
	b=UhOTb/Ep5It01WhGJLv0YpELhjmlk9ZugQCJVM2mocSNoq1flp/GYFgBhoU7yirytxS8
	 kkwY9L/6ZGWC9ZNvOMog/KCZEpzn6iBniGEPBR8y82CWCpkuRg7aPIu56uwRl96B8J6EV
	 dZuZz2EobLI5j5KEb6Wivb2gUwNEhhUti1jEp2wB6ZEsX9y9R92TY/FvRmZY4UIiw8VUT
	 emLa/4aipsWnmSRt+FmDr3ITVhtx1kqyYFNMOxV9TlQ2eZCiOejaePrnSyM63fzmtbcP1
	 9HhGC02ueF2CKmXG768sC6QFs5AtVWO4U7Ysn+XpHCplgRNudY8sk7Vz4SWms1PrjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmOEHKq0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334AA606A333
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334AA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmOEHKq0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVI2j096376
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=; b=YLL4cfEHjzsk5xRN
	xPDMB3kT/KJB94BUrdFYR9Ydtqq+Fgf4IldSBtB4YbIbvJgeIOq6twotI38zy/yc
	tpgGXwfwz7qFYepU2XvwjPV9oDP8eJ09KUiTLPccmAA0ENNtNRRO2mZBhDbYOzIq
	msx7dRzJpC/07NOJZGcquw/49NnRszIAkGw5d8ENgS+9SpGC/UU01ZEFBcpr/mwg
	Ry6hG7vLPllpMAPJWVtpKBeS9kAZbHRKEEmXuoSHfOZEnz35/ciLXgzDrPFsMaMa
	lDtq7LgXpcKTzpK9GZQ4FbrxTvxrOeP+HV8K6xA80ZUTXmrotG22d/1JCBfiKAlQ
	Rq9bhA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ah6rn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:31:26 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso151624e0c.1
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 04:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856286; x=1798461086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=NmOEHKq0ofOW6XWk28Bm8uSHfsJmEJpJqrzfMwoluZD59uTKepx4me29IGRPuBosMO
         BnxK5bp7KxBGCqGALjACOD/FzAdstEumVKr+qBKyebsoq8/c80xOF/LPOqxzVGh2weok
         jJb0gAFgw7aC3vuPPA3gnKSqPBQjqbXEXXNY9FFyjUFJjlHoydtHtw76qt5UftXSW4Z+
         yKU6WnOG1FJsb5F2TVr4A6rSSgwEWXAciCR+RCVOWEjHTHtZAAPV1aoRD/Ga5ku3NmDw
         ugNmZ131hlQnhVezmo+TxR5bw2CrosjPwVmyLID0DzGxPpfRefwFXctsW02gGynVdlR7
         A09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856286; x=1798461086;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=i2JRfs9naBEbEOBJPc2rKDeY8FHzAG+1j87x5/Hx/9qFQRybKw9B4InbdM7iRYCKXE
         /L9R8SJDrkPxwulyDZ1gfeTbIE5PcpB7wjjyO7/ZAo0m8Co/ZahdIon9yStC9KlKYxlQ
         ebrhZoXHUjz/8kfYc1SBrTTQsrSWNhc40519SbuMQFw4zHdVPumfwoZ6VvuGTNxsMssc
         gaHek31yRI50dOJd1CyV7c2aSARY7iqj6GXktdNOq6F3cA2+77BAQe8ZsPWUwCi2929m
         9tPsoJhAA/WOi3UmMF0nMEOLLEfh91sy5xaV4W6HbvDP7J/Myxn/bogSjo7rkh6pWxRT
         ul9g==
X-Forwarded-Encrypted: i=1; AL+hErEFVHt+j7NDUBreMr4GkUdgLXmlmp4D/WnigjhvOZaoHk03kvnT4lssz7ARZC+Hu0/fkutHGbssYdd5EA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAAfWUdgDWZdwH1hB20STlo1SOR+a7pH57xhtF0YDV4OhA1XjO
	2eSkHc6rS1w53XltWSJkgROJBb/i53RF5tORLOWaXk8XulV6URg5CKOmZ+ROax6cyKQwK7sAdrT
	xQiC9ohL3d1PhXTV6qt6O727YVVrqQhAOlTX+Vfa7jnESmWDpp2yaZte3EYHIg5rdnw==
X-Gm-Gg: AZFdTZfKRcR20PDKpJEZ4JXShfSy92CFFPwxMdjp95QcSEcNUnb8piZMAcvFJ1riuAU
	+ew+1m9QXaz1Z0qPeKyqAgf+ryK2wM+79JMogivSyo/JF+k1cpparwLlUaoB8cfMcWFD1VLqqV7
	XZGHa8XWk+ZTq2RittxQ6G3A7lpIEBf/jYN1+SEhIjO7bYVrHzwgJadsd/x97wh7bLxYz8T3Kiy
	Xi0UoGNOaJuwHabrrIq0cEYsIKcFWmigXPHc0h+hL0Jb0cgz+RPsDUt3/k980v7sH0Wpx7I6Kwu
	mEjc11BY70BT/bKggeSLhV7vz0drXN3Evidd+CUDFHvgT89uA4uG+PWFRtTx/QVmQ8WkawPx9Cf
	2uuWobmiCEzTsGru39bAPT/Y77y3xvfw58PMfLL5bB06MXxekGHdnQmjEuxmJEPdDaBdJix/lFp
	Oul50FaA==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483588e0c.2.1797856286440;
        Mon, 21 Dec 2026 04:31:26 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483538e0c.2.1797856285942;
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm164757366b.80.2026.12.21.04.31.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Message-ID: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:31:21 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXxYBG2YimbVQY
 biw+1HWELqIkAhpmgg5VBe3f04hNbB2nmxkXdCLx8tLRTT19i71ZrlFczgn6Xu4Hx9RkISJXm28
 dC8RTDYS5hF+5krVIXfEO5RUs2Bljp8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX1bHditTmRt8f
 j1sa6nUli4VKikkU6EXvBRHICJ3hTi/NaT1aiWCCzGlo7nzPsb7QjNaz3piCvJ5wL59lwx4NkXV
 XSQU5V4zKLmkeQxl0hfqmoAepLTrLCJ35ZwxQBY8HJOeY6WFnakWRQTsGP0mAGb8ap3fwqXwd0Q
 SFM+ThPIotPOuvD8N5c0L9Qu9+yKsgT+ahnhWCFjnddf7/yXdxMSmAMNVoclOvRVLOTVLNpSlWg
 Kw2jwC96eklCE3oOyKZ8CDRP4orwEWeno26OOQkB8LXmi7YnJvSHWUo+jzljoO+KZ09rG4PzsK8
 SrOdZkhBzacVyqq9cNTuRP63SUI0wOXgEMrQ010ljAKTgeO1PMpUI2z4MYlA+mkvYEmnvACqixs
 J1TKNYhZuL4QqbWGhHR/o8uyt4I0HacGAyo6MrvRZciIONHwl1tQAqxzCt931op59U+4k0fXSeQ
 2oZfeBBDRb8DMygtD1g==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b291c1e cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=6H0WHjuAAAAA:8 a=5r7Jmcao08ynBwTH8FQA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: 11Lq846JA4CvqHqLDEH1DHloQ-ptN1UE
X-Proofpoint-ORIG-GUID: 11Lq846JA4CvqHqLDEH1DHloQ-ptN1UE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/21/26 1:29 PM, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status = "disabled";
>>  		};
>>  
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible = "qcom,spmi-clkdiv";
>> +			reg = <0x5e00>;
>> +			#clock-cells = <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names = "xo";
> 
> I think we can skip the -names here in bindings
> 
>> +			qcom,num-clkdivs = <1>;
> 
> This should be a hardware fact (# of instances of this block)

Or put another way, we could do it like SDAM and have a number of
node like this, perhaps

Konrad
