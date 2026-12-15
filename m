Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326778;
	b=jfGmfAzsp2Tfc/47f5h62a+ky6I+rFb6CIFHL6a/WM7mR4ZBd+MW40JLE6TxKGJ84Etp
	 Dzez6FPvqODlm9Ik34hnGnKIP3pYirnajvguAgtMWURoa/6MJHRMlCID1K0i4DVmxxOCZ
	 SDBQI0D89v5tncKCyRJk9LYr3KgZIZRPlImy5EHjHUXxiEa6K3n52LeAU95XIsx+/hHyX
	 5pt2Ay+CckMQB/S9r59ZRYrsCsfflHzd0Grw3GMrixQk8FYhXj/0lwk7ZFcjj1Bpp6pYB
	 ur6vDqTIWFl8ItVzrE8OWQq2tbPZ85428/90vKTzMXBTRdUem23r4lvpM6/hQJVdIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
	b=REort/Vzx3OM81w6j0awgaIMbmEvY8TOpSWePA82zkZqT2ESTD4LWR579ch6qOSgJpjG
	 mJA2IaRhyTWTYntl+zV6YbBqpChMmOQthimzw7O81wprnsT2N5Tfp8BcjYH2Feb71s+aV
	 7uovUOMWbhpkhK8J1Q61AFgYAdbIfDJzylF2baGtP+eW0qsZsIaKngafR+mjg6VEJ8pLS
	 Ke4FtBSX1fODfhJJVOmhMW2SkX9iZhL6y0+uTJIID/MG9smYEOxkDDVygU5gA4xc1TFLj
	 /LzjS4yI3b3ACyFGKCCirX/cRTPFLHEbTYOK99q+3vFMPfSDkBzQ3coiRykNZzpcBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520D6606A69A
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 520D6606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF988lk2763030
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=; b=E2n9lkm7+MYLS4nD
	q4y9z3N7nUkrl1m5S5pjwglzVBUjL4jMrzO3Tli0vN7N8Z9GiQkmqVorqQnvBbqI
	MhDkEsEAme4KoV5v9+j38Q/Lq9zOiZpP9wjFcNIFK0eX1O5WBguJ+7YvjX5jFCVP
	BurYwvXsLX/ZCi46lGiRnlmwhwB0lcM1iZ1SLk/r6q/bcAt6YkgTPbWthWDI5ewd
	AaQD3ejg2s9BslmpeFJJ2lbMuGu/JaKOXc1O6YNx/WfV5NKTDkpxX6mHCZT//+5z
	GpOVwDzrLMOagw9EPURdtP/pLkfz2ymwhGOtVSQ0VoYG4wYoFRkHNsQ0kvS28kKS
	FkIkRA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5safm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso1286291cf.2
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326776; x=1797931576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=VykhzHntdCzgBeQUDFkj5zWh/86Yj+aCQn+L0OJdPHJiYdFIo5A+akl3q13zVeBEda
         l1XQ8GA0tn3A1LKy5J9x1G0kNcPTiw8yYV07TPBcTXUyf5s01exi777tbJ57Q8QrEdhp
         FGYGS7iMvQiDN6AFigdTsQXg0u7jd+jsySK0uFETtT0XQ8kV4459+gMwTMueTqU3V7VT
         puwOeZMsL8eB6j457oMMGqnwR2LKPLSCy4fHUUXBLCM5/pxEwHJQcRmKCA9zWsfU2Xva
         eXJIfIaFls7fy4/qNgCWpf0pPwgsMy+joHeldXxay2U2+KvYiz51ztATVdi02heeH1fq
         C/Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326776; x=1797931576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=qCrxriAlHBv52v07DzHZh2Hy/t+a778++e7+/QPiHkfKtXH6pF5Zo/VtTl0bprWJv8
         XSiKcMwRcfnrj0ngHTS1tEI1HNg2oo5ZGS9W+Ktla0hr/sWw6PGCKP6PjYJ2p+Gq6Uje
         SnEcASYUkRKU0j6iNI2bHTbfrPZhu0QJvE9Fp1vn/CCna8iLhPAfMSFFIaA1GDfAcyVx
         jQpRHNxrAaSTBW/1GYgBjDC2aI6YRS5ryuwzfrEkMrKKzDGBC1diTWa6xVVO9c7mYKnU
         MTa7rRP9Yvlv6L9ptDU0O14ZBwJ5ZFowfK5UFZj2xUCAxYX9KG7657/1GtSOld3uY/tR
         0Xqw==
X-Forwarded-Encrypted: i=1; AL+hErHE9ZHhwZ1i97pfFOCBOwxcbbfJxgpr+f2oVjdz9tkyorFcEUJ3e0Gz/UKx9C2k0Vo7mmBgAoGOdQJ54Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/+b8y5blUg5oWcsToBMXMOeBEt4Tv43eHrHtMT/6DB95/QWrvF
	xfUS7YtnDqSvIMV1ZsEm/11yU8wADp49ZPCCGw09k060vjyMrlbmIGabETg4+Wmy9c9CW7QLtCf
	kjwEJL0taQUuAnA6zRNFkQH0FfByFUckLWqQ1JRMgdP3FncqFuUsGp1EHhZeirH3G+g==
X-Gm-Gg: AZFdTZf0Inn/UiqyXpLkm00hwrSwm3zjbgkf7UeOVchffPYLnSpU8XYEuYos5CcBAH1
	qFKlqoruUJCdplF046FQs0dSI/FPLvzv9Uj/W/DRJobirK3WZS1X7De4xowqS3eYiqQPywQjuHo
	1CJnl39Nr6xWuyczKdJ9WfVh+Sy47TliWI/oGLzH1id7JKEgo60O0UR3BbgFB+hNFzPT16L7H6q
	NlICBoPo8KDXv9gNARrYa8WxV28JcPwK4LDHmAP021ER1N/N7voAxJKRjWWYgPomMdb5h7bZH/L
	BecMwK9OAz/53VSnFSaclF8hsumCe9PxkRI+BQfDzDtwcEhasVa0+ZIZPCfaaEdtJ/4oDC2tkqr
	cZRNz4N2JVQ3uF7hKs4cBTVX4rskJ6TvivNK9qWgMfrRbJ3j0CjwOxzbLgeDf/jKZs6AB0vc=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895421cf.4.1797326775635;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895041cf.4.1797326775083;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:14 -0800 (PST)
Message-ID: <8a1293b2-5088-4390-ad2c-7f62f6173f42@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:12 +0100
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
Subject: Re: [PATCH 08/10] arm64: dts: qcom: sdm845-lg-judyln: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX0ivXSLyhp42s
 PqAYpXADUZ15ssS1pQGlU45kIFiDUhpcdYlMSMizEhpj96SBLKtCBjvZ7NPiS1zZmiR7VDyb4tz
 pGDzQKm0OCrfQFD4L1KrXlC9XNW7yLw=
X-Proofpoint-GUID: HkKOc7Q8rNUFJXq8fltb8495EsDSMOk9
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2107b8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=H5PGPPoHJ4rsCDFBmSgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: HkKOc7Q8rNUFJXq8fltb8495EsDSMOk9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX3n0w7rlYwi3h
 KwIukSiEMmx6xHIZZc6GmdJrnZP2vaXc3yqI4X7JfrC0q5lV/EbZbt00e1XyBk0dagFWfDeRNIZ
 D6T3Ocp22LBTKuFacrmy4D994qFfm+H1mj9J60fl/QwJhuvzkPgVtBDN9eARblIisHYyhgB6PQm
 xRN8CxoR17vkf4ihvu48jQtl7Qb/EKqCXLEhQGKjRWW5Kcyp73jDKNeye9KxgSzNNj51Eg81SO+
 gIr4+HXidli/j7BAIXgu6fWVXoM4mZzRt/XVlc5ZsF4eUYVF26va74ku2odSX6j7pnDrtcB7Nlx
 aphqn2qIF3NunU7NA+LtL/SqIXaY7MmqZZ+gzd5M/ixZ6DNRMEYPHrS6IUD2Cv7NJBmBxRdzLpa
 QOYEeYZInEX+DhFpjFwe72H7Lta1nbyuza9SDKAkBTCUeCXugjkFcsbeaxM+bsWvD+6N2upu9FT
 KQ29JSp3PaQVRwwbKXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on LG G7 ThinQ (judyln) and configure
> single-charger BATFET current sensing matching the board hardware.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
