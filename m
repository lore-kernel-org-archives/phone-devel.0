Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645824;
	b=UNcerWtBvKTN6DyQ4vDi2gfB0qFW2mSfmEQMUmn8KCgpq6uLFAWmfwgvSbTTigcc/QfW
	 cnmPI5I4ovZJqCK7+OUlsLTRR1N8fQJGkma3Rlp8cZjf2VBfG/3vQ9WMJTW7w8CtslNLi
	 qAbicClqKCfFwlwnRVKHqEsEb7q9LkN2cAqaNl8sYKPjZ1aSEWgJhu0FVZ3dbKFSTXXbe
	 bPOYYU7IUoradijiP+Dc1orJ8N1EkZgWxPIv3+WxiyhDt6YDAr3MOKmDqWEotdd5wfju4
	 IYyx7JibfocKgGLT8iKwWdaPt85OMvfj5o1WYYOBuZkqwxXmcyGdC5kO7Ux4GKumdCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=;
	b=SPGNnasETuqFZPUsCjvRIoZjMAbixnDA+fOp1V/69QC/lphIVusAwIoavsEQIqqhPwpL
	 Lwo2cJy4tFfpLjMVhtE0HmqEWES+NTpwEQZWQ8UKyH/08rDbcIjG3f4uNBttUFtgU6lfA
	 eD4qapVsU8Ab7MAhlowZf2MSIqkgNqc7xhp05Ae2JiECpsnI7YAFJyRZSF9+uuwPaXVgw
	 HJIKLt0T+h121Nvkrr+B84wVwfCGsSYSXKFlnFV6KI2Zde8V6Cb0YH226mz9C3Z8S5Z+u
	 f7U3j3jVy/MFNSkpY88+mZyWB1NctpKqQZ31B7ol0XXx6JPkcudRA6OKJJwoWB5T+HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEhrb+Qc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuEYfsOy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFAE606A31F
	for <phone-devel@vger.kernel.org>; Mon,  7 Dec 2026 12:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEhrb+Qc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuEYfsOy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQIUo1409074
	for <phone-devel@vger.kernel.org>; Mon, 7 Dec 2026 12:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=; b=BEhrb+QcUE8PnmuP
	8HzdSgmn0TGPrARv6AZcZ9Y1gFkE6IjP/OD1LFBs69dIGBYNqhs5ji47thdZxi9/
	SetI2kC2lXuVIRisuY/T/11pNuC5y+B/gsdFkSyYYVOkiQunnsuOR1d/HJW1uklj
	owJRMVckM0YUDQcXpKB6/5vEiVVODTSAYlcIwBxpKcjfZXlE5H1s7K87v+wqlAYU
	3nJflhYvNuE1fQJ7+bwMqrgEO94YO9fYkT94xBmAeFX7ViwDTeIwwEUtjggUG6bv
	6fvkmBowzvHwzTC8tZikEmUCEeB0WMp5XbXy6BIUh9K0YHZj9bAR3Rtdw48+x74T
	/gh9uw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvye4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 12:17:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so5272571cf.0
        for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 04:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645822; x=1797250622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=;
        b=YuEYfsOy7IeTnpFdIPgNtnUHomBhzvWzdjRMHzZvd3B1EMVyDcyfD4kzxGdNt6jx8z
         uEZ1lTdsyjcPOgn7Y2oftH+Bd3/VDh4Aq+bohVpfysmrBApzPNlBpAdpF9aCaae7Fhqz
         ktKTe+SLOELdjQa6WrMTrMGqG/nLbnoZkqovywX9VYdyUhNKahhmC+nRQkq9a6Omov4P
         0nNcbOBy8FgsD8vrgEjoSkFmoSiu1b7UGTFXIv3M+WvYUduTz96oql89+MCwAdU4VxNz
         hV6bKjBQdY/u+xtgFTjzlbyswNYXa2etikCwo4NHRrXipaW4hNZiIwIWhA4fqWvpMiPH
         L58A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645822; x=1797250622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=;
        b=rzSPIWibPmwTa9rg61wLLAeufAplm5HTwCTlazCRK9t8KagFwUhSIuUcavzfaA645O
         nb6Ys6nlVtohzutavwjHCmSIn2ou61w2s6L1NumPd0rqVs3SKQxeEEF+uhQdQuuWNbkt
         Cs3WEtZcSv2RmQj75TNHYzWRVKk/6ONfKtzU/2MFcw87qbJdonKZrN2CQqEl0SLRSxoi
         /x+78GjhAYromVAzHiCR3XyArAvXG+FO0aN0/xn5oIwMT2fHQE8x/UwO0eCsu47vaLIk
         Srr4gFY96T5Kpyxprcjcbss+q4EWLYV7aX5I5tCzRW649+zfgcnE76tX99yuSya6v23q
         9zHw==
X-Forwarded-Encrypted: i=1; AL+hErHx/nDXCVw/szDntDiOg+jqb/4ABA99XkdtjA+whMtFHcidOZudRtl2UQ1WzOvt9d8Jmj+JKskzLZdk3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/66gJzE+f6ySNKnl3UzVSy7ZMEowRbZV0lH1PBKsObAm1Yfv+C
	UpUoq0G1Kr/anBzmRtMBI1TBO1OQewyVfg5JeHVlJhiNeKbZhC/svpBaaVZH9IAXvxU+Aqm4ZnN
	fe/MhqLkBI0lVErvUN80Ik9TjxwLg8hFXo8EO5N7X6xxZa79MwRW3csE4Wg78mDpOrQ==
X-Gm-Gg: AZFdTZdQLhNUS4SN4qD6hpzLiKQMUXqnvrbYxZG7XewPlSPDRi18VWOeh/0w8lnCzL1
	Luocr49N5BKy2+EL4L/lsnejl91/4Jk0zMilSk8Hci/fhmP+InYdLGQNaiPjd4qMfnabRC247+g
	0PpeBsLpuWGXynIhTtZt6YtBOtiqhe/Ny9JmdapfyoO4ibIYvh/U7y1kNGVe/E6u15BYQ9lM8v6
	SzZkmwtUd+7VQQXOEPARK4Am1rfM5jYzRa7d3c5bqk2Pzg78kGuUyENxlwQRv52fy8pUcP3F5MM
	BYoa72dcXBQvr60t6QJJKo3IpXkoC5tM2Ots8EKlT7K8KKluYebxdLzd3FDdKHLc4VmYbzjy+/N
	GBj4mZOwq5ULf13hWF0yMEOgfR1o1s6tzFkhSDDvbatRRE79WcqVAZv1cOnT1D05isAvs8Q==
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr105080721cf.1.1796645822264;
        Mon, 07 Dec 2026 04:17:02 -0800 (PST)
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr105080391cf.1.1796645821702;
        Mon, 07 Dec 2026 04:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e62asm62927366b.28.2026.12.07.04.16.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:17:01 -0800 (PST)
Message-ID: <083d7651-3f29-499c-8558-252b759ea90b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:16:59 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: sdm630-sony-nile: Set pin
 properties for volume down
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-1-14a00d0dba79@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-1-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: sf5Jn7dti2s2uhrKJSvTXEMeBZosH-6c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXzcSmxJsENZ4d
 09IAVKwITnz9Tx0kKmrvOy4VrTvhRJmIrVlLVmhIGs7JW1XKzO32GKHJoYPWLug9jjbzzPPaUcb
 BsLuFfvTalo/rTVQB8rIDuC39hqceulFWFhFp2qJtekmss2B3sGDOeeow9hadthQiiiA8bjwzZE
 NJRTEJAx2KZ3ePk3SGcDUYB5hSr3lzcAvdo6et8dBFMk5F3hAX8d8aXpZx7J2WUq6OjJx7zYBaD
 nfBiPgiG77+OjMxCdY0N2siCXIrtIqzZqxiYCnRFTxXGcY3VWuM5yncM5iBIykAJ9kusJ2GJ68l
 jzlTO7F0NfBhkgh81rezLaTaDoXRpIQrfPQOBO9djvS0kzm7VDqwatTUyvRme3mecz2ZyKaoOK6
 SElEApHl4nlF2ZUeEO6lSe0ZFC0fclP0+f68zfsTEKIuVWWWTFYV6vQl3GCDVKTtJG679H6E09x
 /39TSM9EbPWmZFVo+qA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16a3bf cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=ZEkBDfZtAAAA:8 a=EUspDBNiAAAA:8 a=iuJBO5WxV2FOiJLjwmIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=IqjDwHP2KxQYjTbYCZGP:22
X-Proofpoint-ORIG-GUID: sf5Jn7dti2s2uhrKJSvTXEMeBZosH-6c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX4tQ0hRZXkd87
 vzaLwTjtXu1SM6Tngf+CoInySTi10m63DBk79cofnv2N41P2Ngt6FAYgzDW9fwu5t7pVHzAxVSP
 lUQAgKFm2XuiNHpkCaxvRuWUDI4XQec=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038

On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
> Add missing pinctrl description for volume down key (which is on PM660L
> gpio number 7). The missing description did not cause problems for linux
> in practice, but lack of proper pin configuration was visible e.g. in
> U-Boot.
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
