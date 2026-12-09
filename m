Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827988;
	b=D1m6O0uXsuTZ/xT0rRBPao0FKgfhMC7+eR0OLI11t/9WuAHyyhUUtUp48p/CUIWOeFXk
	 gUNiAXTUrk6JiaWk6t7yRF7yRCf4tjywEbzaoroeX5kiimEZhfXIOxmEqmhw4G83zwWwE
	 ftlEuagxzdnSt5MmSJbk+9yo6F8+Ep2+mvjHrD8vck7a668nXmb4T5Yq81yoaNFUQrH/P
	 MnuO7N3V1lyH2hnd1nsyz8lLY5TECIBe8nelzvDhQUGP0F8Lz6yaqLbHg4DiNqmnWgHek
	 tTy9O6PYTYHlc8bGsO73+BVxmsx341nSfcaQaII/Q9xt3DEr+HYpZQ42PSU866yDmkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
	b=PPsq4nY6t1xW1Ldb9KwBm5b1VDWjQq9G9sML82HfPFh0QcFfHeHe5DDcOtw29TpZya6i
	 EpghaD+8ZGbAas4KO9NX+e4I1Y25kr0cCJP2sTnn57+nHr668jjP+2S8QqMPwkdZS6+0W
	 O+8vgUZZG19pR4KDuQYqZa15qE8VLj20+LS/yCL9ghvY0Ni8xGSr09I95zJHGrwGuhOUx
	 9dyAoSEWZ7KIj6jkAMaJYl9lIarzTawVizotof7bhYHpAwjz5OlzrtWT1y9en2MMr0AK1
	 0nLPIlWot7a+jH0RHa/tJxBW12qMRafXfWjRK0BpqzwP2XI1vsjitJjRKxKQRsSURwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABA960A381B
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABA960A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkhm3088312
	for <phone-devel@vger.kernel.org>; Wed, 9 Dec 2026 14:53:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=; b=OYPzQs7GmHhzG1qU
	feBZlBFH8HQu5eaWiCHw8C/pUSmp0mnB2F1fEYi0f5ILnG4JNhluKiFdd3TM998e
	0urLFahKAyPNi0xyE8YjeRggSRnPlhFL/acLPjEn6kdBTHG631GTY4GWd26SUeAQ
	Pucn4EKUTjEuRg6ATufmhFMitMeU2Sji55fFe8lyIeuCP4MvNEflv1hX1IwDNkjC
	UQ68KjqI1lQdaMLvDq3tEQFh/BYX69knpvk2BRY36pTjIoRIujmZCEqqf7HQKbOM
	JsyxEkx0iUaCjbcI9QOb9CAUrbXd81ZGD7aty+cPLnwU2va6mlTSe1Dstqm5FIrN
	Ba7X/g==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t47t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:53:06 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f22dec700so14030241.1
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827985; x=1797432785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=g7XrysONCd9DFAHli9H/bNofbCsXJs+fJSeu4Spbc+5IFkxLyOm0F3+naVoJRz13ee
         v+ixe+GZToLfQKNQFR4/vXmuQQejF+IdC0b0gcgZNrkJ2tBA61KrkoQxu27dDc2Ez4zr
         2BUaJv0sruPoOS+mB3eInLEUiuChTFFVD3ftJzuXjAVIrAeJlObFQ86qiKnpHh6peP1G
         HEuIRkTD0fM8ZFVdjLUg6iWBYMfYVP3zOePw+udmFXdLcwz/t4xPLiQiPtN73ihDDr7E
         9+B/p+wGvmDHb30YS6mlDcm+gIrhKY8GramhWI603P2bfVi5iuXE6JpTqR93x3o6APBp
         XEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827985; x=1797432785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=1ned6aCnaUBuEOhGxRBKhRFiAW/LpKIPrTPc9mI7hXzN/7XlGpWGSiWZzlNss9GRSY
         bChBggiT1+iLJBRAwo++wg4cdefJjSx7fEaJpRbtxzMncWYBWMxDCCwLUNaaiAgtpUbF
         T0ka6piCSfzUA20QpvX6PW8/UijXCPFx502YmaR4GHFRu6itbUQhAVU/kDbEzro/hEhk
         5bS9oHHRLachNhn57On5Ys/Ruz5DMcZSC1lmzOL54wE/qA1YjZszTKJ0jNLvblqJV168
         RUDo2JU8LXZw4c0pMqQvICCm3mjlziUO7pUjpDbvaVKyFy9ZQum/etLC/ju8Hoo32w+j
         8QGQ==
X-Forwarded-Encrypted: i=1; AL+hErF/Lo67mSGbmXCjTnfiBHvkx+oVKpk7VhXKP1qlhedbx0mIwsFF7lQVkH02nq6pQPkKsAzZzyxgjh78kg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNmxbamWfk9jfEfBThImpDxSBcc/mNE7VxnZirx2ijrR84UQzI
	H2iyjA+REL5bTzhAtar0Kqdhq+WGXNlD1d6TGlhRtRZg6I/kKlyWj44Vs4Xw9LIF6IBQK8gWrN/
	5Ga9AWHEYFdy57FKM4FzdAulTDL3vvfWH9mO8EC1S8qXs9ZCBx7Ajcg70M4aWYbPl/A==
X-Gm-Gg: AZFdTZdnBzVEgKM4xc7XOr/TygwygBlKzbH6cTXNO21gJYCc+o79SLMjUGc/HeAL1zK
	MXv8T+9375RRdyRVSX2lRa0kwZUoT5h7NCCwsaFF5Zas4iPEX65LChUTZXIeP94zaa8gBy6DnD+
	re2hpx0gmjvgozzrIY5NQeWvYfY5v+6KCqWE4/+/xfQrnRlwFBpuezjZCSxYjZo0WGltRxfSz76
	8IJ0hoUv2KBxkDuDrNwEX2iCqtar53Gw/3SJiA6vEe0rhdN5If2ThWkDhpNBhHXL4wmA5DfZzWc
	bBXyCGE8CQVD6K/2lidBi+nTt/UY/cChnAuDz2TxHQNX0wxHEo6xToSVItyWgcY3mfG6ItxNGiU
	SJZMcA9h/vlg9Ioz9vdS68k1+CPnRdJqOHKXElPvVGcHf/MUVFSYfAgw3BpwR4EeesywMXQ==
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663164e0c.3.1796827985471;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663113e0c.3.1796827984998;
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm87064766b.3.2026.12.09.06.53.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Message-ID: <1adc096d-9735-4929-a3b2-90929e8f9bc1@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:53:00 +0100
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
Subject: Re: [PATCH v4 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JS2hWIwWDUwKpQ6dQO8q7PqHxtpg2Vl6
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196b52 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=SXzkmgPmAAAA:8 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=n0UiGyqFXKWOzHnssRgA:9
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22 a=EWLf6cg6Bh5aS0AxDgDu:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXyFlR4MuGfrdY
 DJTrAxmOOGXEnDKiEAFEddwBjhSwmtroxdXYZehYoUAuLkzek19RxSbrqCuUPEzPxfFe+4rcRsY
 9AfVzTJ0HMdL8BBMOqnKAp2PnxsTWPI=
X-Proofpoint-ORIG-GUID: JS2hWIwWDUwKpQ6dQO8q7PqHxtpg2Vl6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX3wrlL7De7PcS
 Bo1ZxMt1wgNlPek14Pf0Xz6u4IksJdjV/q3p2sEP8m5HnfC0njgCQH5e5/mjD0Y9K/B9e29Owwf
 BxyMusIqtBvevC/i8jPn8QBHfBJHejmoADHX3RE32jS9I0ULcTzF9vr7ltcc95Jp6uR5JxH/AKa
 gG66yTx4VpJQzb0fPEOjYjk3v6b2bI9/JUG18SCfV/i9nB9+VUzsaF4suhndB0/L98IJhwx7kN3
 sWUWixUvB4dMzrz91jk4mmCmlm9YsjqYO7tkSJ1mDZPcSaJdPqOA5fWlpOkCMRC1dAY39hJF0uc
 nQtHdZvqemK31+yaiSZJmvfK/zDQexZ6Ue+JosOLurdsEbSHlAGUgdeHWaAMfmuwq0n0Vxe3DNj
 MctPYpOR9ALCEAHwnF6oEaqeBcgyHPbajvSftzsyGvzaD78+jsI3lM62FEUj2sErGkwkvW1KRQ/
 VFEbRrHUkqDo5zm+kTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

On 11/17/26 9:23 AM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage (in millivolt)
> read by the battery temperature ADC into degree Celsius (in
> millicelsius) using the provided lookup table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> The lookup table is generated using a Python script:
> https://codeberg.org/lucaweiss/batt-ntc-calc
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
