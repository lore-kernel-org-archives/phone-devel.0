Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986795;
	b=TDczE7WlRHfCxeeiHWQKIoigK9nmo3NEkOBRnisqbQ45HJ6oF2ZykhgZQpe1KjGy2BRL
	 03BMuq/DdxYVeByQa2q8KbNTDr8cZy6F3TQtuBNPH5/N+sLSuJBZL/y61cr/nPGcAVRFd
	 2LmuZ9ktghP7R31OsQbxEKBeddQ6GWbz1z2fNssVjHRdv7JfymPiVT2vxu5nmD6TuvPrw
	 OtMEn38SIbYVggdA1yTKWQ6GHJEuo1HqxRsaO6jWEq3SCBABLWBD9XfVwTmYZmOnyJ/WB
	 3193+IQPt+RTtXn6QvD1v9V4wKUXJUbOJ0M8fYoWP4ywaUsu1GJ3z+s8+DwR/N26Rgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
	b=VNRLQAlSaayfc+E7Uq8j4oc23A04OUv/N/oTc8J5TyR+jk5GgvWEfnwCoXF27YJgKXWl
	 6kTvel9ch+11KGNJbQXP11VxACn6fLw1ivCJctD+6jdPouXTwVomMdGFepuxnwuyUraRr
	 OEnyAfKGx3OHt7SNq4hz1KvI8pTGkUnHnWurbrkCT8JrSOVVIxuz4d56vmpekKY+PzW9Y
	 M69zaZjE/ArIucuqMwFkg9kNCK/vXLAJ83fl7Ypaxf2ha3KbdzwLkvUiSXpjUjAdJYdqx
	 gG7yVVTECMV4txczcXvZLJzQgX5EP0bg2FEf0biGoeSfkNR2fZnB9GvRzXbsfSJXTxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bxEZ1iNS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjmAtKwy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D625F606A32D
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D625F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bxEZ1iNS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjmAtKwy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pnSE904601
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=; b=bxEZ1iNSGi4XmFVC
	nEyvcufsSS6M5JZ6MgQVMO2sBCzjPWlywZbysR5SeYaHIPV/NrHK9ZfkKzc70tbb
	Nd0ewtlI71dl5Snx9aWwuBy2xj/n85cADBrEmYzfv6LQrSgmTQBrTepUugbF5Yf7
	HyHnJnlA/PelhzplsmfBpxtkPndX3F/gbkxcfulL+t2imJNQidn6cRVmBlD081xh
	01IQ6igH5rUHXr4IKLy3WdKAzVZoxDehJ0t2LsU51mvyLckk028cygPyiXCiQK90
	7+UvFmGbBVXWSF4jwhxYJ69LfTQAFPx1Ce5t02svsRTG4Dsm8zB0AtSa4o8B8AfR
	WtvrHg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa45q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:53 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so3035891cf.3
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986793; x=1797591593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
        b=LjmAtKwy6dIYHqh8qpVytIUhMMfRC3Znq4Vnw3ZSjNt1x7pUYcJ7LDz+z/aa9x42RB
         7JXsAOMuAQLyv7rUQ8ZFeYDAAeY+fjNOMdM1yKW3p3nVAauqBIzv/F1yy2DD+ZriIK1z
         OOaLbmtKodgu92TS5ueqKlQDuu3XXRbpA1BtdqSeL9qsUtlorjWXQndfj8HeZ7qcOcJ9
         LlyFOPtHBSC+btlV7pl88qs3S6MDIclwOn8aEsYunVPvmPlqfWQx7DU9Xi5oQfEbBaI7
         gu5cG3KRx7OjXavaKee/ksXh+62T2nd6FSCkTttknn3dEUphqyzBv+QlAucFKOgBPXQF
         eN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986793; x=1797591593;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
        b=uzdLW2bOh8Lmu8rokVWlEcYbhQoyE5V90uUCe0XRLp0RR499HLTJTZKMTT54Fo5wfV
         L+jtl6VRhlU3ajWsrqHkJHa7Xnfc+fA2l3ua2Fenn5Qranco8q0ZiHcJWupKjEqneA3V
         YaQCOyvhXw6ewVtFKrtV/cImbmeuUzgx++0vaTmgjUOBOdiWnizcNCNH6ctKg3xBtK5J
         jHNLAG2Z75eyD8mmzWzQwPEBpp3jtiQMKSjStbQIQT/jsXEhYOHKC1VHZeaLOyQT900L
         Hcjnc2Ubuu/CBYx2LuKsi1uU6gjfRFdkpFl9MKVzk/fe5dVD5LhvHysarjHf3fa5fe4k
         kuKA==
X-Forwarded-Encrypted: i=1; AL+hErEOLJjuEfNTxQivO0yKh2CPcDjifGnb49Iw3U+uL3MclG2RPgM9mbLwEtu4LN/HrriwjJlVNNYF+SgsXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ycVtPT2awYgcYeUfzl1k+eGwpogR0Iy6uSwLabvGpZw96S0A9
	DWEOlkdmcm1fxj1uHnoC0vWj4r4/9KpzSTtXfze3EEhPhnJW27isW5KvdnVyWTlRso8VdQxkfK3
	zDDc1uZ2Lgcv6hyAvzrROeATWOW/OyPS1piGcea+/BWCDz0lWzr3ckRhqKNLDd9kgTQ==
X-Gm-Gg: AZFdTZfnOsE4COfh9K8EY6gBOhOALFE19fPY61xTsTRgKtR1WxETunavnxuRbzqu+PJ
	m1Dce6FKr/L31/CAEMUXT2NafMdd4OaCzPDqAHW/hY7eNfXJpNP6kYf3PhmhYz7/3QezZUEtAU5
	gV330H0vixjqdRWptoj3mgGFNaC1kEZm8hQLpmGEQahl4FTmfAv8EbnFPPI4dRiHa72rnHxWIhH
	F6bwINo1HAO4fIiFB/MoGqxRIJDhKVliBsih7Ar1ixDqWb836vPrQEZhY6JZlHslKwscaXUPhva
	XGS9T1XEmhibN83OcpW8UDYMkpFeMxWuoZJL2tjcqoqENRQmLgMvnAopEETLUg48UvkB1+e6pB/
	06rDX91ipKSj7nVqGToC9HT7Aljbc0KyieJ4Zb7Qt+YL3zI91EpaXP5Pxo3YuSGreSiGvdVM=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr12049491cf.0.1796986793071;
        Fri, 11 Dec 2026 02:59:53 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr12049071cf.0.1796986792453;
        Fri, 11 Dec 2026 02:59:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm68237066b.48.2026.12.11.02.59.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:59:51 -0800 (PST)
Message-ID: <650a7ad1-6540-49fd-adf1-5880351b66f0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:59:49 +0100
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
Subject: Re: [PATCH 4/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Correct the
 sleep clock frequency
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-4-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-4-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX5vdHCmN3rAsI
 5LQ8iu8eRPwxSUXv276F/CYiDcVTc0BNfWbze2UlIsyvLMyn3m7+N1YAXNfQc2hion7VWWoW05I
 XqSaLpjazM0aUDaLy+DLP7TxqhX+P6E=
X-Proofpoint-GUID: GL6dYJOlW6F-r9LpmZKki8wPVviB9K8u
X-Proofpoint-ORIG-GUID: GL6dYJOlW6F-r9LpmZKki8wPVviB9K8u
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd7a9 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=cZc3kA9R-qXKObxrICkA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX5f+8BqtXD3bV
 SjSDiK/ttrRZYi0NXbaXp7fh4wPTuGjJZddDSkmMB02uHTLBPbxPU46DmNNZo0fO/ABF93dTzO1
 xdm9rDC9APCjxjFsPfahEqaFwWyxIjH29Wh08zgMTg9WeRaeUY7+AXI3/s9UFoG0w0QhYHZMWLR
 iTspYJMEgWwEGj+bEx1BJsObgbyjVPdz/xe2DuGdhU7ON5i/hOTLj9xNzfvyO8PeDRTcRj+Xxv5
 o2x6fKSUphQGthEQ60g6lVwccngZGkzgBL/7a7vmqzX9X0OrEHbfMQKRoUkngkA58KXRpyhBh9/
 QQ2n63Z6DSOtjVbLvrcBeEtpUflw7SvUfwJR93gw7KjAIJtdeppM4boApEhr8WtaSb0MNGrQB8S
 +Kgxv8FD/e5S6G9/Y0qAQBeNWpRLog7DlLdsu0/pQTvPyJxdN1IpgN440m4ck6Dgg0z+cDOG1eS
 sD89zROFkd0Hy5xxrDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The sleep clock on SM8550 runs at 32.764 kHz, as corrected for the
> other SM8550 boards in commit e59334a088c3 ("arm64: dts: qcom: sm8550:
> correct sleep clock frequency"). Use the same value here.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
