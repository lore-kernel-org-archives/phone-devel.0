Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998046;
	b=NcHCcn1tsNMnQntZViVx0PmW0/bTXy0vl89QtbsuLUGdP0YrRuNTgiqpUjIMtsHltjfK
	 zJ8FV6ZWy5rk+1abxqwX1R/zN66XHGaGrddPy0SWswN8NWi3XFYJJ7tmroc7tvgQd+eck
	 ol+JYwjIfqFfPNnLQ8m4HPSzvEL0gpq+nct0w7R8SeLywEP1GNoNjS2JyIs6gwhkyVAP+
	 PIGUC47F9yRzrlYLKmnS7qUEgOsgjaH49wDB0ySKS0rNWY+s9uWeCNL2URIGfrCM3HoU/
	 vpUhA3llrTrLUkpKuioXrmdKFmyREoU0yFwS3Zi0Xs+29+kdnvg2PYe8FneRVCfJSzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
	b=2qclqipJQQc0eytS1PqbRHBb1aVFF61R/NhtG0TQOXCbFLdC+YO6YBuqy9BM7c1Qwj85
	 GIQnBBiskA71Fb40SBChQuv/CqdM2K4rh8t7mc7ECldiZxym8GSTAuUuYivRbqMzLqNHc
	 Pl9n8w8BcWWlWjqbr52FYzYJcRjDzKdF/99fIKUtncppu4nU0b2r523feUFJ0XuccWTFZ
	 7gtcBBRUobtj6Xnt+UocmGIEu0kLd47FPNS4SZl+2KL0r7ewmNAYwnHVELLTbJZCZizOv
	 ocOhVBHD+pRvYCBvcXFAANMU4Vaqcfr44mUF3U757nQpNiPFaT9sY1EP8HKyOjVCD9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D76606A329
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D76606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8po7J904612
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=; b=dn5wora16WVj82JR
	+Rsi1qOos0c/2ZkULCo436uRfhS+wFohQs8zVO50X7d0FRKCB7q5mH30zlHzBHpH
	IHWh3kZbVzlnarc2CfCIUUZLlcUJH0W44fLgpqYx/dgWni6Qi64cKD4tom45TWav
	2Qj6ERFdHeC2/AmSmesNnWb4zuC9ClEW1S+nr+lQfyFtitxTRLy7aliR3VVf93zH
	4PZCqNDwTnqaFuOqZ0dMX0z+nM2wG07q8n3TzLHpyxULWwIUH9jBWKf8FqsWesvw
	GpadnuLI2z9GpueMM50ExhQNTovIgeCSLk5aFepCutILJuj7ALhh9qg2Z6iVTMdE
	1mR/RQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpapm2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:24 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0282786c5so59635e0c.2
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998044; x=1797602844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=CkpGNGAmId3Ohb0h/DDhOiulzJxNtOIkQLCeh0Up0UcE3uIwNSX2ikIS1mfCVYnyjO
         ipZYgVJbEhqXM91+EdhUx4MYQ8vmHgQr8zbZ2SGwqcauD9hUunF24SDyEmTQzLA+Kw0L
         c0NrDN4CG1r0ZNZVKDa/O5OYrybPECOIhunHciuh2W4T72uUSvC8l8UdRRmzrXPL/+F/
         VtY/Sn9zyZze6of8Z/wW8CqeaWIzpxPt0gcRX+6A0ESaN7uiGASO8rjEHq/ElK7UT2I/
         dFjKcuCJ9BSUtVsvX8LDi8/tLC+6Q7ovlN7q3/HW9Nr7CUZN8fJnwJQ1K7/Oo56pg3OO
         S36g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998044; x=1797602844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=HfsatpIoKmurBYpBiMO6zeBYagSZux3DRCed5iktfWj2seJgolFx9xuqg9rulq4Dze
         2nfQWHuWRNVrI9LB8rcr487n4jNBWPCY2ke7+Thd4hrxdf6+e7GJdPAIzcGlOVX76Y3p
         kkq8V7y+uGbdfFKE4Q/aOLMACu5VOhyuOEEPxn9Y7HGm8rksdWN2C/+qvBDzjZyX4h4/
         SzHca9wn3b28jby2ApOa1mcUBoKGKYMRZhezC1VynYsZ+08Cds4DBpL+XmDS56EIhbXr
         EgST4eboDv/5fYc1Vkq0e8TGGqfyxzGiHXcwoIak3xGnNKFcfRpQ1PHUBHwbTj1r59I+
         HWkw==
X-Forwarded-Encrypted: i=1; AL+hErHhJn0zxGqxlYZOdw8yEagn4iFkdxsAkCRyJM1uGJnwagmy8i+ybR5VA0L/2FrCQ+XtGXnBPQxVOmcHYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uElUr4Qen7MLmfBuk8AYyA25JnsrFJ2xZFgBSexP3H84mnQwFVk
	Hy7UuW+it37CGV1H8u0E/e7GZsORbzILi8T59FHuuHXaMDeSeicS2Py4FBzjPY9BnjsVxfC7fAz
	joRrnbOoSKL3R+Np9FGg+NCX7zOlBSDX4L1AofSRWwzfJyD/UTrRBDnu/BbAeSei1PQ==
X-Gm-Gg: AZFdTZe/9rlFSQvA3hNJJuU3kRuxEHPgoy2fSNePYAuDidUO0I0bxG8sjNKaIucETQi
	u6ubSTEeqRING9/XLQq+F34ZWEFA9GggMgnDTiNIRlACrAhZFV6jxZw8qzYK+oh4Kuhs41RS9Vw
	f3VxUtwDkWhoez4FTAhWeIsiOdQGh3GRPPbigg1r5dVRz0MLDg4FeO2jAAEtu3xfCXDiWWb9NxM
	KYeY0k50H1GDf3Nr4qHzIIL2lNXrc9pQfNYSNOTGhkfA38ZIM7bJB8tBmyneih+mcjUrKyFwnAM
	d05E6WupB1jyPASLrwggtTpyICKncttKPBgfXfCnM9tHxLQKSMekw/PvtF3u00AjlndWeouCIHH
	Fk7DIzMqDr7vDOnrmIkeDtJNlDDbVgpT63Zcj2G+D74g3vQBlm+TrxH74kYXpyKEI7bB3Tg4=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769345e0c.5.1796998044116;
        Fri, 11 Dec 2026 06:07:24 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769244e0c.5.1796998043418;
        Fri, 11 Dec 2026 06:07:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0994fd1sm82099766b.35.2026.12.11.06.07.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:22 -0800 (PST)
Message-ID: <e7abd6fe-ca49-41e6-9762-085ec9fb38e9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:20 +0100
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4zFzUo1q6adu
 svQVTFZhYVGlnBW69LkvE0ym+ByFBTjw2EMTFcFOJGxjqHxywMXuXzvtUtbj/6n+v9OxgOFDg6J
 /E1qBYjf0Y8sCTgv7JecLO1VPq5vus4=
X-Proofpoint-GUID: uN-99Dzp0PxvNdg7qrcfXN9mFHLtHcYj
X-Proofpoint-ORIG-GUID: uN-99Dzp0PxvNdg7qrcfXN9mFHLtHcYj
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c039c cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX+p50REKPwoV6
 puk8JfZbbwdzucrCVL+iYJm0+njGxhoOjzuQQILnl7ojUtuKuh4GOhhSk7zMhFnOv3wu/ilqzO4
 MZ/TS4ImjDsWoRgUX02jYF7RvZe0k7howFnr+iiwgevaprSDcTFcFeXGxjWasp7tzszMa6ze2mr
 3Arx3Fm538au6R0nnqncZHTWvnj2wo5bmgiIE92+JARuyFCnKRH+5Rxw19JSETec98Ssr2QTM7J
 tB36nlo6rK0wIqj+GTk72nWqpp3lcOlURv2m3K4vef29NCQS2WdbNwe84wbAL6KctIgWvC13YU9
 dlZL/h37VUT+zlSbu88DDkzSfrpgXb+I5vnTch/7RC2w3Uo8UNQVZe9aaUm4oC7y5M5KK1EgIQ5
 W9HUFbd0VIqKBUC49JrQRroUkusCrmiP+B0SkIIbPHOC+8G0E29cVvHTLFdfmG6WDSByuxtZEx7
 cD/a3uBXaSsZOZn3iLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

> @@ -639,6 +700,14 @@ &sdhc_2 {
>  &tlmm {
>  	gpio-reserved-ranges = <40 4>, <52 4>;
>  
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +		output-low;

Drop output-low from both, the PMU driver is here to take care of
the GPIO state

Konrad
