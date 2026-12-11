Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995771;
	b=TAVhHidXx+XhLGF0SHG5swCRBftksKnZ4qmVbd+W7XWu21QgaNtQnQc5isfeeM6iUy8K
	 k3D4vg6jSrh91jvpe1f+WDHgfiiptnPCTGqy35ypar6e7qw/+AXZoO+gD+wx2XV5Bl8fQ
	 NF2DO6NmAN6Mv3qifYDeUlac6pXlFiPzbynQ6bQqT1HTkKF0VRfVhWD84uQK+ftLeNr29
	 wETTIIxhe4PFJPMKgbaM30ACL/Y5fY4JjZySJRkMH4vAKMhtm6NRNjjpGGjSkiu1pi6Fu
	 qsowHN0l4TV3avJnOTqcZacSJLdb8rW1PaTNkH0Svwg/LD3OwtQm/+ya570pHmUR4Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=;
	b=rX6yrhC88OG/TfEFkj9mFfXfiktFVYwALkkiRWicXraGUsuduCEVAtbLErYeU7VCv3Tp
	 ZQvLqxlQjxauNdDAQKozWn83XJ2+7v7UBACaFGzd0Bbf6oNhlkWJW8l8W8OkGDajbB8fR
	 xQVUGMP4NGzsDIoD5bfLQLKbvEBnd+hvlR7ngpl3vNV3up80A7zn6vOJnLG4BVsSzyZfO
	 rIUEUBMsxWXlk2BndTo3jvMAI5Toqfd07/MK6F//Hv+bvUsnNDlMqJmwTDT2/7upmeGiT
	 M6Y/Uwec5Xj1qDuIKsWvK8/naN0sPWLphjkhjYpkcklLfS9AccjNb5ScRvBKbwVm6BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nr+V0LgG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbceFFAV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6B0606A325
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6B0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nr+V0LgG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbceFFAV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUvC2956602
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=; b=nr+V0LgGmtVoj9yP
	AMOLHreRFr7vNrcGrpaylArFXll7wYv+YBJRlBw1+PYnCKCkGVXqPm01pZ5Qi5mU
	d32CHrlXtMfBRnOCQ8EfLHmwj8J9HTj5Zo7qqoOZokm2xqqCaWCrf4TG67GllXeK
	RYXM8b5YMyIwLj0heTIJNIAeVvVpR9+QCGWxb64vYe1WS9Ny7jZluXikZtrsltGA
	t+cHb3Lz9zoRLyKn5hixh/HjBdNiZhR7fsFik1VapuDlx8cKoiBLqTQZJsbSsz6d
	nJhMKiZHArpFloJyLlhtja3S+wp3Mv3Avs9Py6kD/0zzqrq/3QGpqz5AoAqZuMyC
	h9FQEA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw34gg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:29:30 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so2007741cf.0
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 05:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995769; x=1797600569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=;
        b=dbceFFAVauEbF+qgA9eMlaNk7jBRKJKshmg9NGZy3WVNoHlIhPaxqsuKjFYXyd+you
         9kX7x8mQDgq7f/tWNi4KS2cVBlTL3D09ksV8iTUyvZQPSvXVnXRwOZZdmBQ8TmggEnVg
         OOkm8UVaJLoIR1c172WGjljfH1tTe4D/GjC7qEZFVW4Ie2tUgu3O+7Jd2P0p2IS2Ad4K
         BlErEaCoKm4NCHx1bgqW29hZMko2+yrxI0qUDtxkONbDJSVtGqzPopa782J16XZisV/H
         pXZ956iEYBN0N3ie8f4LqArAF9OaPc9bhxxEW1g+Uc94JtiYn1bXDe8/leU/R2chL43r
         TZTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995769; x=1797600569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=;
        b=MYMykXUe52T5etOXsTb/icARSMU2tbWuS4H7M5GfVbh/+DesF6hrq3K4zxpPNWOmDn
         K3IkXgSoNmR4+5rYiK1dqr0R8HnbolSFlCG+5W3pVqYzLUYyXFz4EK4WSitEmo1lMRe1
         b24TgyeuUk5wdFmXupY+Hq4kTKvdNJ13N1bMEJvdNERRC7RNZAcIhxRbYcf+EUFVivMG
         R+bI/rdX/881Y2hWh2qQpYvLXpwX3hxy02vsekuZVD1SiQr05hzxO6V38ts9VgUeNOhh
         C8IIY3Bn61rQbhJWDTV+mTu0jO2kdIyt0f1HJ/aWID+d8wjITU8pmM9ZiD34K2Y64Cvh
         Mqyw==
X-Forwarded-Encrypted: i=1; AL+hErG7/8cl+pdn9Go+WlhJvN70+I8bFcKSlVcXQc3eJ9okuL89LkZPKsHaitppQgUEHEMhPBqtWYuA0+xEEQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4X8bY4Z6929CwUErfQl9jjkYT1+Vi0DH/O2cAzqNs26aGWEo2
	3Ud9sWPV+z1HO3kFqb2Z800ATsePT5PJKG4XaIF4rIJGwwHiiaTTDoYon+d0liXHbo+299CQHu7
	Tl0Qv7o0dPY6yi338JKL8keUd6pOFPIXiBoMQiAnC+U0ieorXXBS3RO8DApOCaf6Xww==
X-Gm-Gg: AZFdTZf8wJIZeXISN+FV++F84ntLh9e8Vpo43ilNV/wKcbYBXraqMbUkktY5o/qYwyG
	Sejx2cNd7yR6MyalQBZez7eWlCOPSZyPxg40si1A521NwfTF9bUV46uo4vEF6ce0foEivBj7qO0
	a+6BIf5yP0vNZjLITnqlgkaQbMBNBxLiHHDx39bAvoS+G5tISXL4dpujcqg65gCeIgLvW4ZFxvj
	28tGp5rbraiZbV6+vzv6xMsMAPTwNweQa7r3hb0Klg9sPvXKGb6nrSOlycUrvMwgtg879GHCam7
	aKBLjEFChnACYcXFvd4weKbi6Ww3CUQeTAS6sE+w36ObecP6E7gD48efo3brSH5Tg/1aNpXPVik
	A5CvlIRYANx0bHJ6gW//yka8qwf8igr++je46+cH6JTDDoL+S3LlzZh5N1K1JWkELDGeMlOw=
X-Received: by 2002:a05:620a:4eb:b0:949:6e6a:e85c with SMTP id af79cd13be357-94ae6d81285mr376973285a.4.1796995769345;
        Fri, 11 Dec 2026 05:29:29 -0800 (PST)
X-Received: by 2002:a05:620a:4eb:b0:949:6e6a:e85c with SMTP id af79cd13be357-94ae6d81285mr376968785a.4.1796995768767;
        Fri, 11 Dec 2026 05:29:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160943728sm723481a12.22.2026.12.11.05.29.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:29:28 -0800 (PST)
Message-ID: <933362ae-7072-4d3c-a1e9-aa171811fde5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:29:25 +0100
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
Subject: Re: [PATCH v3] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX08Y0wPY8ho1d
 d1LMFrmKerw0DNSHOVQIgGJb74cggp01kgeMhYPq5oCoLz6nmCqQBzzNFhZOziwMvhehgPGYclR
 TLALq6GNJz+3L13zgy8KTGcaIG6rn92QpOX5+9/XEPPyX2CGMKYqZxBUtmxo87nFryY3wsPTx/E
 6gVoc1drkclcwx8xaVAGuXHTWpR9c5KdXLpzeO6dpyNIntrQVG31YFyYc/ocgOrxxi2uZTx6Ucq
 6lvTP9B4bCXRhGeaS6DW2ujQl9CMfrsL1WFcBgHOhm6u82r/BIpz4FSSU2gtaltZTpfhGdCYdyt
 LtSVk1CxqSj/7IEjyGx3EU45MGygGvDrLxVNFZQ3F3QnOoAkKD4YK+YZzDou+6BMjBnlVrTbLqn
 rQ2oRR5LFbOsSbUxAezT5FVvQse1Exgp3SmFK2vkFvMkEwATT54ezaxzGZHkeNHzyDFZYXgZvII
 BcX5Vh9CmtK6KQOteeg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bfaba cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=XmiYohXuadbeDBPi9fMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: RnhXKnYsTKxrIRGJvDvO1voE_LPHE6r1
X-Proofpoint-GUID: RnhXKnYsTKxrIRGJvDvO1voE_LPHE6r1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX+DLB/HMG+fW6
 dq8PR7OXUzX1pgJzhe8TkdAEPiug5xb4sECXm4Cvp2Hhkohk2SYwV4ORwn0dYFFPbgmD29kpANb
 fc2jbp0XEO6ML09kxh6FbdN9BNt5oBY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053

On 12/4/26 9:21 AM, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
> which includes a fuel gauge as one of its features. Enable GPI DMA and
> I2C controllers, add battery bindings and enable the interface PMIC fuel
> gauge.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
