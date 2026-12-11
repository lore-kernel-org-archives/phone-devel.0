Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998015;
	b=3TYLpB+Lj1UiwpzACjnaD+7vtgr45Ofy/DMr/5HW8U1QP8/A2pePwtqLs3xQEWGOsoky
	 Vgv7ixcjoOg5KAEQWKw+mimIgVex5L87GJvtbcFoCL3Vn8fl0bBasVWvDOTtCS7zzakUb
	 Ar6fR3saxEqQm/hqqBWYorzD7AM1y5ikNiAlbST+pgjTgT/8zUDZkyccpuXosm0qYtTk5
	 MQg55p0Vcx9b6clvbWXj3clC2U/t554/X8Z5fGcgH41o4Y6UOexUTKdWeMZnDRJRxsxvh
	 Oz65g2lWVtwLwUtmfCLOrEPeEl538SXxl7jE0gZbLiNm+dZhPvF2ijZy+8RXw20gziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
	b=r1+S6hE3lcLXTTuhIJHQ5pKe1JC2eY9cf9LDuk5yBGi/yBJkeOpXBUeWJeo2W+2kW0oa
	 p8F/fe0o41fBhaIMnvy9Ik+DcsLm418z3+rQOrjsRMXDckQA2ZWfQ6TebtUVSGMHT9mqw
	 tzxCW1YFa2n9jk1257mOny7VH7lKFKb2qjiPTT3z6IpSuKzRzQgiuli8b3q4mKp7Ep65T
	 hWAuV6akti3x0KkZvvr8gvlADcGHAH/eD0/OJgkgpg31RuISX15aUDOmkKO/33ZPYmIok
	 AGC3DnUKhdeEGobCQMwBn4sTbywbETS5gFuM8h5LI25ZWUeXObs1bVgxlQ+shvnu6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/M5eiIh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC72606A685
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC72606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/M5eiIh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZ142019782
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=; b=DCzJ1+SEl03VFKTJ
	xovgsMKK8HbDvqHvirHf8p609C1uQmoPcFrvcxD8gwzIw6jsHnx7YgV6b0Ly3pHA
	0+AU6ll3zDnMmiuaRLKmEtJc4mmkod6656i2qpXEMiGZNnYl0RiwxnFqYVRz4tDc
	LH4YFANV+r/XGzzOoHq8x4QIhZ6sUtcfDPGDXo+RtoB8Fqpm6V+LR6nBbZS/BsZq
	6fqAVnB7ILy8zXGp/iEo8vGPWHDmNaa1Xw0FQUWJl/PMdl4sFnu+WEy7pN9cH6yW
	IwHlmn/iXUSwNuqQZUSAiT1iX/AQwIFyIy5MFIylmFR5ye3InJgMpQUGHP4JNVTM
	2ST+Cw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1ujpp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:06:53 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc2c798d76so46614137.0
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 06:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998012; x=1797602812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=Y/M5eiIhDwvJCdPKZ857innBH9DmUFLM1BLVRnXPxRBDKPhfosPhtsQBmwl6RuoZD8
         IgjtzNckNlRaFiwrgofz9XHnrsVH3l7S/HEiaRIBH1qSw2Ds3Vvb/c8S/spLtCQ/Vdoo
         WKWnJct4R/2sXzY3zFiXISQ5pPRnHJUTkZjBcTmPgHuGfpt9m20J/JoT1YvIpHPKo4PQ
         YSCkp9W283y8NTQxLV1lrGYejNxLHi65CZbs4cjSajK4u0iAiNyOTrwPJt/9HCJrKsx2
         UvH4PCNYZ3Hz3C8trvRm1Mpt+qT1ecZDVsdR+ASX4bRTCBuOy4CQSgdCU4Q9v4U5GXzO
         Ir9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998012; x=1797602812;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=UX9QdZbTFkyzQaqah/xmv5gfpk4QOXdMbPc70ZvX/C9Gm6IOSfm03GSwxydpdk3lE/
         rZ4jn0vhKGyPgx0T7JpDA/f9kAjnW4qR9OemcwOMyu9lRKm70DRGJqROXGLKzmEAh1KZ
         FO/dCQGEPTU4HmR9sqvOVcZJm6Vg2BtFaDp09O03BXnx/uPeB+vnz6hW4L/4SQJJPgR7
         On2vYJ+FATUUqyWReAj+pnxlmM0dK8UxBXPouhu8heY6jHhSfx71VdC3A40VxhEB9tAm
         ktuArBja/1RN87gcPSkZtiF5KxBti3IzPBZ2Nus32OOop06PfWxZD0Fs8ab6QX9RvZKk
         cagQ==
X-Forwarded-Encrypted: i=1; AL+hErFtef+Pjuda2owYrzMPB+JccoE4sdT60rPKq2dcgH2rQ4O+WwqM/H7l131uljCv3fTIld4g6qpqWeLoaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBgTriIBZHQjhLWw1M3Gpds8xhmCK5aKP3nkrFnpEk6N7g+DVG
	Nb8M1u9uBoVIGDov+gqvQwVjgxOX8Jgcbj1b/pBpzzVYfmRZf+/Md5Pktt8jeKRDaS24i1RiqB0
	dV57tIW6Dy9LQC/358D79VwzAc/g7QgxkiGSbZXyvx0JoyKZDf7umrcwYRQrXH5OatQ==
X-Gm-Gg: AZFdTZecS8JUL+7aoap8hmBlrZ+sLeDN6vkputU3JMavyIsDp0XuwLPG3iJWJ906/M/
	7I0EyfGK2XgtLknyyy0wa/N9quXtr2cHNiI52zA4/6qRQYXse+kq4xD7Z4UsDS3bdnHdkvChAOr
	fZt+HPWiFUZ5D5nEUevqOoTghSGsi2A5mmZDJFO5l2g/O9DQ4SrO/XosmZ/EWzC00wawGhglbki
	3b2xCCYAwXPSAgP+9aT9pb3mCh5EADoRLM8YHMwujK4Gs9FMJcv7d5rMAcdUhIVUTHJ1JgT5yUh
	tkZV7i5+QdnFJgecHwClgt1nT9LupbUipCanonlGsWcXPKtNxJwp0qgpJI/Ev/W7Vaw+Xr2Elib
	A+/EDTkxOnYn1c95snWwea04kzIizBe5O/0pgnKHCpgW+Ja4gl63x3HQ1URCWqmTZx29h+f4=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027974e0c.5.1796998012227;
        Fri, 11 Dec 2026 06:06:52 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027879e0c.5.1796998011465;
        Fri, 11 Dec 2026 06:06:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae72bsm85251166b.51.2026.12.11.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:06:50 -0800 (PST)
Message-ID: <19cd05c9-f7f1-4292-8239-68e87ffa20bb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:06:48 +0100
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
Subject: Re: [PATCH v2 08/10] arm64: dts: qcom: sm8250-lg-timelm: add SW42902
 touchscreen
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX9mjcb0jnN7kY
 0vFqi18ljKcrJqWk3yHHTuL2+6i0lYiy8hxaWz1e0ZFlEh1R9H9fx8OMj/SsKzfqZERior6/nHk
 mk97hOFZ6r0U6MTP4wOAJDqK+kHURKCPG880JyKg5QSIfZ/TAnnEqYZYzgmI5zZQonP40l6hUka
 gsDi3f6QHl0m8mkLCIJLQCBE5x/6FdwjX8qDF9uxlfkbxBdqboHaJc9VagcgdPEP1EQv+Gp674d
 6U7JY6ZdE8ZCK6CByrQMjwxpXWC+ofG10OkLXnlbO1WLXpMi+gEpaB2Rlzy7pCN15svjsMrFluL
 dK1WfZZY8RAmmCErLVp6NtOckBKpHz9xdzLrU2vWhT9lJj5iezdpNur8z4N0xTyQNpWPRrM0THA
 O940RHSPwL65Y7DA+1T5N35VBwANmPeEpiRnuYn02tObkfeCUSPlKgZdrMP4Qx3mMcd7w6b3+at
 4ZG5RISqAULFfiSr5Uw==
X-Proofpoint-GUID: 0Y3RMtXM046POuAFNt13G4rhXDLThNFm
X-Proofpoint-ORIG-GUID: 0Y3RMtXM046POuAFNt13G4rhXDLThNFm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX/QTsECcXg0vP
 AY0VEKqR5a1VMwiZRMjl3AlQ8GusJ3QvJKGN3p7Z5Zo/e2r63BjMrjss7V2Io/dtN6JPymJ2iZe
 KyNq7Jn61fBHql4mmE2jg7PC7cmqFC8=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c037d cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=Y8ln4-QtFXwO-0fGEvMA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the SW42902 touchscreen on GENI I2C13 with its interrupt,
> reset, regulator supplies, pinctrl, and native 1080x2460 touch area.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

>  &apps_rsc {
> @@ -461,6 +479,29 @@ zap-shader {
>  	};
>  };
>  
> +&i2c13 {
> +	status = "okay";

Keep status last, please, with a \n before it


> +	clock-frequency = <400000>;
> +
> +	touchscreen@48 {
> +		compatible = "lg,sw42902";
> +		reg = <0x48>;
> +
> +		interrupt-parent = <&tlmm>;
> +		interrupts = <39 IRQ_TYPE_LEVEL_LOW>;

interrupts-extended = <&tlmm 39 IRQ...>

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&ts_int_default>;

property-n
property-names

in this order, please

otherwise I think this lg

Konrad
