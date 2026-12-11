Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998075;
	b=dR/BDJfHMbISe87lynS9Ulc8ddU5T5a1RGvWwBqqVgcI/Qyl0I3WDTTRefXfh/KbROKe
	 b1FlNPaoSQmUt5JdP+rMo4BLJH7IlVQ+hf5GuBm7vIkwieSp7v+WBp3Ad2LDIurZtPcnE
	 TDq5Cy/1h6CRMNTxUe0KBFbL/MyiFwUWxgqJUg6m51eIZU+B4v922N1By+YoFtRu4dk/8
	 0S51J6ir52xbUQMAz3NxSw3cRZpGWcJcdX6A5T57GZD8nMbONhz6aYqQvOdDmTxZcP0E0
	 TTk8zslBqkwIsDEHR5JCeQ2CcRWpwWQhsp1byFbUKnxPm2AkLKjYAnjmutoJEjHA0Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
	b=2QJlYfwZrhOKxSZMMGnYg2+seM+F41lC+dJRIxqaDo7naNg90/hEUGEhnmKA938jzNNB
	 vhBVqyL8nY/tXI+1oI03PeFPUpJ/v3Ca3AHBe87b3+tAeQINNDNH/G+xpW56nk9SxbpoB
	 Vb3mB9gc7Dd/JvA2aVkiCkT9MbXhp4iE5LfZJkncJzFWBRIEW52jJ6W3UFO1aDCjvol64
	 Lb9MhNDF8YF++Fuy+vayzUJxp1mU39I/o/F8eFlqybdBktB4vRTPA0lvEMZdeuDh0wwsb
	 v3NCinmiEjH3yn8Szd4zajHVaNgECnucUWStCUi7BVVL1wLPDXhCisDjsPf5RU4nh9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DpBaM/ZN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01ED5606A325
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01ED5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DpBaM/ZN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUsh2019465
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=; b=iwPzOWkGZ1/uRUCg
	FGJ/Dmu8DBkRx6JeoafrkTA1bIuMmlmBlkTRqZp/YmjRub0Zm83/1TY4JlYpYz6u
	Z19VJ+LqjV5ofTTlpqrTZSo5x8ovY6+EHmUrGqMLpTebXI1D0+7nxxiEvGAWj/D8
	EnrJyHa77RsEPClF4khpMYQJ/9Bp49DJdw6Tbs9zZgWCJ24cQg9GITZelLfp/Wz6
	pFr+RlQysVPxS+G0Ilp2i/Bbo5CNnB3PTC4YonyCWxv+1yLihOu9wkO2LDxSmi4B
	3fqO+3FYeeShAa5JbXCtIytL3poDkOBrtWNsrKtCH0eWZNGvTENx7zVJisFPcr+W
	BYPdbg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1ujus-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso2739551cf.1
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998073; x=1797602873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=DpBaM/ZNIWrtWqQVbcnFviw8rxdN+pZAYQVDqU0tvTFZZb240AuZuWvVOQEFSjzfQP
         bmAF9aZPVSvppBd09fpwUbk+0RQYROkGvhaXjrhgNPHyOdNFSipcgWZpg/xWGP10umxy
         aAcJvwW3KozyQ22kkNxxHxBZc4teKvkLi3zvsav4yZMCsLLNbjvMtVk2mEpAyqLgEfd/
         WvGIqGJJv2hPd7GQmZqoGeaJnSBwMc13t6rwT458AmYPjSQUrPSxVprU56zNsOxzB64D
         cQdBKEAWuA+vGsDkBTF4PczcYZazgahRFwVYiP0Baulg4xuApzg5unkvA+5aJUbo6zr3
         9C1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998073; x=1797602873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=ndxG+Xxy0qIcx3lR/02W0uNgoi2BnteGXAe77G7RZQCsNXOpuZcgY8Ne4YXSMr/ztP
         hIRLtF0kjgSUEZ93B8jn5Uk9ZZ16/UAXSn7/MNVyG86i6WRj0PKLiv/FsB9SwJ2ay/q3
         wptYfaZIEiuJpxdM1xOM0S4iB7u4/ASHNtXgzNpIoxmceaOSH8xCDl14AkAZA8S/LnKB
         8sZSktkGmfv13paA0KO/MdCS4dxOrEoxY+6Z2hLtUPjdqUr3dxle59dArxGay/EV5JaB
         XSHv3975B/0ve35VXBpkDLXOAW1ciX6AJFQddn41JuFStNoKG6LebOa0Dgd+eX/WcsbO
         B1cw==
X-Forwarded-Encrypted: i=1; AL+hErGnTzyWHoW3gV9BwTgxtiiiq/FfK/FfOTE+UMOKnyjF71hUnEwmiPFtuxKYPETDJFDKNeR36U0Jqi01CA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8XRozYJOw7gjFJ7pj7y1i3RAnlEqBnX7ViVrWpp+obtn6buB8t
	G6t2W7kAOjhY3aohr79oJg29BE9GbjSCYF8/OtmiNwburEqqycW4/m83Dpg787m4NLqiAZB3wCo
	F87UoE6paxXyvVFrk1HC0tWYY/aK+azLD0ApO9HgleYUjgzBpFUR5YhljyEQMWBi/pQ==
X-Gm-Gg: AZFdTZdMiflsZutYhs2VR0FGEbXVznyfigQyf/vKimFncyNY42dEZvD1Rv+uzo+YztN
	LZjsD2bP9+ME8ylIMOSPJh0I/fbZH4/XhS4EJ/RmKBDY+kYOcKPBfODGK6cEahwUVCIcFmjLHi5
	sv013u+GBG7VmIUxIXjSekHx2Pj4Vl280aKhE1z+Y0xPowx6IGrxpWmc1m1KHjDseUgQrrTsumy
	C2QNjqpWbX47+aTXMhETif74akHNTynC+vJoVV+saers8VLVoT/2et2j5yyJbqbvlZWT01Y3krM
	mmOwo8W60k4Y+l5KM8JQQc85P6oAN8B5TPb1/6V5t8JgRZlnbWx726RXoJb7PTdqcaFsw5rK+Rh
	bp85hi/lh+ntpapd1+yBDtIUeH7qwkBlA0KyfLZDo2iDn6rBwutAGLtM9EliWRdDYFHr7Wsg=
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983681cf.4.1796998073161;
        Fri, 11 Dec 2026 06:07:53 -0800 (PST)
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983201cf.4.1796998072523;
        Fri, 11 Dec 2026 06:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm87333966b.29.2026.12.11.06.07.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:51 -0800 (PST)
Message-ID: <d7ed41fc-44d6-4cac-958d-5a6e2bf0ca0d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:48 +0100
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
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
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
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX3G88ffKE9iO7
 qFjcXvmxEm7mnAjuIr/+8XUs95kqDjSs8qVYRe2jlgGsTZSfJ49qDa0T4l9XpAqlSesPB9IQ3YL
 g76D4qt85ztL/Hyk4r1y8EZyfZ3s7xwi7idLhywengm7m7+NiXBmJ3stG+8ZlBfXOahQMLvE79K
 lXii0HsDgep16/Q5NpYlkoL4nX4SQv0BN0UGkWtjJAlRWYO98raVrhOVqM4YyDvzuD7Eccx4yJO
 WFkulT+2LNig0ddrDzR7ocVUWctD0wQTQ5lwri0Dx4v5NpxPJ49yhPrPAW2Hg2F8xSLS3+B/I4m
 uF73XK4wXa0/ungJjuX/WhfmZm+1h4bDJIRnypIxNwAgF1cBoMCZQHGQyKxy/DnH+KMycHO1qJH
 r1Awlxx60QUG6LNoqipz6PwyEkDO4pZjqbnBpz6zVyj6NB4MzI5kWAw9zaMpPYPV0D9s14+9pmS
 FULdHtgWP6LProvC0XQ==
X-Proofpoint-GUID: OPaa2WQu_9prkrxEk79bsdTCyvPi1FXl
X-Proofpoint-ORIG-GUID: OPaa2WQu_9prkrxEk79bsdTCyvPi1FXl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0e7CfAUToztj
 ilGHtDhpszwd+fzZ/AAEJ8nTJ3XXVK95rmIx+NIIHhemQCOAnR+dGzBtIxRvlJxr6ADD9GTrzcu
 IUsflKIECaoott2qy3A2mwYCDTzlotQ=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c03ba cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 92 +++++++++++++++++++
>  1 file changed, 92 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index 12ca5ea921fff..3356099696a5e 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -67,6 +67,67 @@ key-assistant {
>  		};
>  	};
>  
> +	qca6390-pmu {
> +		compatible = "qcom,qca6390-pmu";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&bt_en_state>, <&wlan_en_state>;

Please match the property order of the pmu in glymur-crd.dtsi

Konrad
