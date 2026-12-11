Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982789;
	b=iW9kuqhYIDwvIvblHPC0yR91csgIMgJJYv2++TwGLMid4nA8snKe7fTdEUCNqcdAAym2
	 9BPmztas4OewlH3zzLysKXmylHAK2G0EMVBn89hWx8in+6/2fn/xTDOTe8VzBifzBVaRY
	 P2ANoHdZUnWCXCbbeVgeAsarG9hvl+/Mx218fhLdqif+OybYFzoTalsWjRQkFDYXlrqeu
	 S6RMplPTKs8YptUNDKygUXuCwDRPvb1SqGYN6KAf7ReUMBwMmQKXeWoiVT8+TLpjkVcOZ
	 c3tXNIM2uGsW2JDdInRT+FPJcNDHNudnk1oRjU+GUpS9Yf9NS9xpcn5AKdhA3qgybmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
	b=rGKADp2cRQQrD+A6RMCIBQM61hiEGqiKpS7eoJt0x0zGNhu/KZEz5rMYX/EjCFAaRc3x
	 TNBdXdmO1ww3p1s3LgshgiN8a/y+/biFVv1fY1meR9/H0hEG0waIWCXIeKDvtyEgvbGxW
	 WgpT0nX/krtTrOJUgV1VNN9FbRsLlQWmUTdC+y2jW6Wo1OfyS/9IUAKpQsPoa8M6KU2RC
	 msV1ekTconpAR28GCx9hlF/yk3FYXe97BVKFPkksDnh5LBa8Esdk0rJhu46yUSuENnw00
	 nZJARASiSR6DTOCfQ6dVZb/SZkXf54OW+D8LCEhHd2dVmUC7EtG+2KTY84VlPhH9fTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6E6606A680
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6E6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4pK130732
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=; b=hmcRmlcRMukPYS8J
	m1Up2z3mYCp0i/7sSCDwUA49LXUykHdlOmO8QCbEWYqRU2XMbAsPbLN9cF71T0aP
	Bjz2cCfIw/mEWMIji6M16OJFqSDfJKbYz56slKExfttpXalv7cH8wflJH6zOKc82
	ldhtLM9XHG1U9I/XgHGBUDMw/Jj42AC6FAor3O60rBAlCY5qw/DuafDgI9nVW8OW
	rlyBBG/i3+JjFRabqaBouOF0vUbk3iDXH40Vvr30xRrvo4CjKjrFF7FewPfgFuoJ
	oMc3hRGoc/vH5HxIV7Uw0frW7qXn5LTSpjdFke+JsQf5+ApxjipMEeKexPH4jj/P
	24/F9w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8grnm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2289971cf.0
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 01:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982786; x=1797587586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=bIIpXPXqJgRIDB/YYlMJR5kB7zO4q+4psIGY8n2mwNUry9p7Udevi4J6lnDWMG+4CS
         W7YYU5oHg93AfKaP47wXwKQSHESDujqsFvhlTPgn4w5pRlE9KYCrXKCPmHMOIpyNgkT0
         HqCLwJXskgt9x4hLTKqlRQVbq411irirSj9gEV6/e+UuFYqP/tIwkPxUhJAvRctFo8jk
         IEp0JRBrjERjESs3T3rB2mpv1tTL1B6nh1y2HGJLUPcUOSwgZshSMAtPIOSSfw1hZ/rz
         CBEbg4BgzX/QRlALok4cXhnZvo8sRfsLZeZ8nb7zfkXFKUxZfJhDbtPb6BdcgMUgs4Xv
         MTNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982786; x=1797587586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=ssHd8zhv+gaOrTkA2GtwOskuZOGHl3MivpfNKqHFOzEtjupq0zmEphtPDXF2GaFUWk
         Zc42ol9K3a7q6/THM/WeBXJHtSZcuxit4SGHTe8A/DFqeLlluBWpyeziR92Tet7qq/Hl
         OcyxBOxx7oqhULVGlSa+bkhnk309fCHLeWUVBZ91yiBssJ/HweezJJ6N3jnwzYcHAcX1
         ZG7aBq2e+k1o/r84rfi6REpZoFtcOG57KuSoFGGFPay3pWiHauMngTZS88gxV5fKfSSe
         BwjSO7hdaFpEBVo4+GZF9JSKOcnx+xTehEBkYfBfG54j7A+SJ/Z9MaOakIfCntlutKLP
         EIGQ==
X-Forwarded-Encrypted: i=1; AL+hErHpFoYuG/rylv0b+VWRytKASUr+oQvxDJwUZufUep2E9vOqBE2LY4a5jCVN8WGnbK7xQ2VE7sQL3yB4HA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+y9H/N84ZXOsR7hqPgR2sYKn13R20mMHDXmbdtj8IdEmoeQQHe
	0JBPGSNHIXZUim3XjdleaPXCjK6bz8xXW81xd191ocjGNFCraXVz43KlVUIi4+6v9pMyc4Yc/nH
	gxx5Hb6J6MQV+3M2vZYnXZJ5jOOceXgzcnYpw/CZY/kL/4iITIkrKyetgA2eB+3M5zg==
X-Gm-Gg: AZFdTZcYnVOJ9o3Nbt98Y1UUbxw9PBLpL5OuigA2spPiE2IqRFTf/jzPGzQiWQbKWmv
	seYxiMNPZCku6V6xFL08n8SLbVNzX0wq50/D1uUlsi/AkYcaefvnkYMH1WbIafugUDlVZn1bdNm
	60ldXs9NvePYbJcCPIFpEzlV//ceBYzrXd7o6O0d0Hi+EZL5tGF0Mr2+nwGqIkfTtHJS0cMs9fe
	9+P/m0d2D7qcb+MUVCxrbuFc/U/bvUC0fes3A6CZtfyOEGyFGpMJIiM8R+Qv7FKvXVreQzvZdEM
	3v87W1HbJilNoJYg7JhscisXe13kVHp7jEWDdyREj5Wza9g/C7XTPlPuTMhPLytHIM3C8G2FuWJ
	TwuzcQAc1hUcU0eWDEDmonWybazcFgjPjPvRUsntEo4So5anK/vE719kHPO0VxuZEIXHPKXE=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6275191cf.5.1796982786006;
        Fri, 11 Dec 2026 01:53:06 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6274981cf.5.1796982785553;
        Fri, 11 Dec 2026 01:53:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0972fa5sm62700766b.33.2026.12.11.01.53.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:53:04 -0800 (PST)
Message-ID: <2b8e0d46-031e-48ef-a9d3-0be13ba0385e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:53:02 +0100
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
Subject: Re: [PATCH v2 09/10] arm64: dts: qcom: sm8250-lg-timelm: enable USB
 Type-C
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
 <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX/QRjzIc0mmw2
 EjTPzpeXw0PcBCCO0eleb9isv0VRnM38n0YBiZBxSKD6Tespfeyoe4RjydSjD29sgkfVMT71QgR
 hcM/a7FQhJkHbHWetyvTmLxacAqKKh9yp1KjzZ7hhKMGR0p3n/70SmSLFfU/Z8VU2x1IiOvBFBC
 sH4pxBTT/7G/wWuFXQPHyA2fyui6OQZKKDz4uS8HOICHwvgYhPSRbiK+PzXTmdV8Ws4YMP5XgyJ
 +b6TCINCsKooaY7hY3tXjFV1AcpNVrW1Vhryxpx0GYPROiR0VItF7fUKix7Z1DtoErkBIwgHZ87
 lt+P/Rt3oF/EJ7WVPFI0RC7PBh5MRf+z1szDyXlsVBgs2F/r95yvP9iK70187qVKMrGtaBrteCJ
 ZHr95C6x2fVmmR3kBai1NkIym78nzqZ31ajV4qOTk6p+aWVpoKZSmRS0NiHRWw4y3AHW0wd3nJI
 V07tK1rvgcCvylBUOzQ==
X-Proofpoint-ORIG-GUID: UWuMlbCcEtTaJbxFjL8MpAW5lSC8S190
X-Proofpoint-GUID: UWuMlbCcEtTaJbxFjL8MpAW5lSC8S190
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bc803 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=q4xH9G2NSYfFoaas9PUA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX7UM9PQEjJAWK
 H4Oxxop7Nnmn1EtQorJnHG7JyjQ5NXYQwY732JwU2YLZXhSi0qFkEwqrdbScn+Hl/Nbc/oICAAs
 kqzZ3xCBj5nFUGwd3gYAr2E/U+1Rcs4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110039

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable the PM8150B Type-C controller in sink mode with PDO_VAR up to
> 9V/3A, and connect the OF graph endpoints for USB DWC3 and SuperSpeed
> QMP PHY orientation switching.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index be5b894b677bb..12ca5ea921fff 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -10,6 +10,7 @@
>  #include <dt-bindings/input/input.h>
>  #include <dt-bindings/phy/phy.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
> +#include <dt-bindings/usb/pd.h>
>  #include "sm8250.dtsi"
>  #include "pm8150.dtsi"
>  #include "pm8150b.dtsi"
> @@ -556,6 +557,45 @@ volume_down_state: volume-down-state {
>  	};
>  };
>  
> +&pm8150b_typec {
> +	status = "okay";
> +
> +	vdd-pdphy-supply = <&vreg_l2a_3p1>;
> +
> +	connector {
> +		compatible = "usb-c-connector";
> +
> +		power-role = "sink";
> +		data-role = "device";

I'dve expected "dual" for both power and data roles

Konrad
