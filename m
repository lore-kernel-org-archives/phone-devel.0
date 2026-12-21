Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856340;
	b=w8R3tc1a/1hlnLo20PplnH8FHWKuwugRPwp3uKA7aZLbtXaEHs/LZbfHMO71UOWHyDlO
	 4x53BBJk8o/kkwvzpHmIl2+fWhaYQrJOHBvWm4LH0aTbMMKsqZbIQowsqjkn+GppYk3ou
	 nZzkwRRUOR5IClzsevLDtVk7G+kIUildR58LRgxN7On3u6AOXbUMcc/XtZwrAyoQJo+c+
	 1NEujctB8/RNnp5QVNTxwWV4fAIfGEWgW1EXtxRjlAauD/l/blPKmZmLsND+UBmotpr2W
	 ChaYsgLZkpd//3FHw8hoYcp1KupwEOTZ5+k4NWHv6LdvBCx7nYOmdIyzIgVWSMUpGVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
	b=D985C5iW+9zExunmuMYOHZO2O7nxsojvlxxLhkOms8RtvpilU/2zlkLUPoR7faHjpVDi
	 J8EWhpqkUGnyfHyJiJ2CqvxhY0sEbZ3gvOTYo6ylbwSuF/qUIXctA3vkeZ0UHbBKsZvIc
	 iFynk2dd8arcBt8FT9oH7EQIJn7wOoIfpfIJP5VPDluWFCxHrrKM7yYOQ613EBzVZhAJM
	 046/YBtrNvRF0WW6or/UqP5FjjUHl1SVIo2dUkjAG3tEsqugEXFIBFzLubTf5bTDQRKHA
	 Il8oa42lAQbNvaBIyeuFmIIICXyeqQH/Ka7De2Dls+59YF++xlHOsFv/3qhjuYqVJjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PE8vhsWF;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08133606A335
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08133606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PE8vhsWF
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d20e63de73so245214a12.3
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 04:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797856337; x=1798461137; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=PE8vhsWFThQ+mwsH07adTcp13ScciElt97razWDNXYH6UZfbKHVf9+4RBs8uUiupmc
         n0VCb6gj+8zwrNE7oI8rAFfJWvitQVnxXNq6wBsc8OH29INRsrloEt+spR4fcEbGsTyt
         hRmn2JBny0Mvc+RL0826BxNnxd6zqfmP1nFFi94iaeKxn91wUlTjpw+pN4TRhkggwo56
         6xILoAKQ7/sKJxaDPZDzEmfWkTDrv9oUFn3OFcFqYIPRZkdQsXOpyTE5UnJdn2WSx8ID
         eVTJYBQepCiOXksc4uk8kfPFHdeUQBjEwk2NgCD1nNCf1+HUyezCAXgiy+vUUBsAFIae
         KMYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856337; x=1798461137;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=XYo4unM2xo290W/W7pPxWyyq/Z0SX+0/nd51gZM6y02TBTMFcZk6ljUhREPomadYoW
         cXsJcadRdR/T2Hixob+yLAhhYeB0ML/+pwEkN1MOpaA/rcjK5AU9yU8R1Wxux5J2n1MW
         M9YkWf4YaQr+6Z0oO7xAvQLU7AYaII+1b7QCb6mj3wGgHZwOL0CrWmLHfeyCR+iZRqUW
         Qn6Z1xj6DUOVNcC2K/FvVBv/QPi6IpnqJa6t2OiRp0vjs05Jb4C+Y9vCv2t7kIM21198
         8G/VnmkRkqaT94uvkqucCIZ53ZU93OIiwi2kqrUfo4kIud4u+gMUAtYArXTGHmAC2sHr
         Ou5g==
X-Forwarded-Encrypted: i=1; AL+hErE9pZf1pBrEb4HBKaBm58/eqTxWlh+04HZB9LTjc1mGkSFhoK65DSkm9PJFeuH/oh2rkMtpU/KynYU+zA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtA4150MogoUXWgwhjuNDHjzCcvmWbiUg9VcVf1nHfVdmARp6b
	f+NTU4ACks7DSIyDbJQRXX1B3X81VV+XQ74mRf1UU6y1d5/uhJ73X+7opZ6t2uZJp60=
X-Gm-Gg: AZFdTZeR7WVlk7Xed/LhNifSO1t1ExaFPngg45vzhRF2J1h8tg8BlhH0Dmhp97t4nlV
	lo6XerpqMmMYaCDjQSAzLawKN3nemTW1kBpZsUIZMdjlVqe4oBw5er5lYAVg/lwPKtjNUzVbuxG
	k4EMSk3OBG3hXlC4C8H5McmAKpGPDwCtJg8tR4pU0+MRyTbgvn4LvQ2z6CxAqMrF/MfyC0uYIei
	oD3V8lxmajlJWXREHO+kUerhdyHl9wCZ2FaJb18ixqYri27Etlk0QO0NCEhoWeMyM3AsPDs8vJL
	V0fwe5sJ2d9lTHeGCRijT1Z30j7w2Cc7ozwmrQL6bsvD5S/rrvs/xR1WASb0ZZXY1wyub4Xnfsz
	q2N2k7/BdUtTTYFwuwNCNmVi2qjlyqUbcwsl71wyy56CTgX3M2xneXkftNwiSCmqETcqQoRWGFo
	5RW+aBs/VqV9ovtqzS3mC6CV9qjMZsAuZHx7X9cyoyUESCeexlcu+QCWx4JB78M8ZCFO1Y2eXUr
	Qg/DJNxL1Enx6oCnIAuhjiVYTTO03myTIH+s0M566kFvVvV2EbzZgLUANXcv981/nmZG/GpUX1B
	R+ncpAVoBZ7YahYQRUrtB1BwRWq5MW5f/NTulm2ZPNbebQiRu9SakB7kUmhpd4LIQZzvtHpZ/Ud
	EIKtehwzaAC/vMh+X8Ys=
X-Received: by 2002:a05:6402:cd8b:10b0:6b4:329:109c with SMTP id 4fb4d7f45d1cf-6ce613e309cmr2329271a12.4.1797856337215;
        Mon, 21 Dec 2026 04:32:17 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44443c77sm1898875a12.18.2026.12.21.04.32.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:16 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 13:32:15 +0100
Message-Id: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>=20
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts=
/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status =3D "disabled";
>>  		};
>> =20
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible =3D "qcom,spmi-clkdiv";
>> +			reg =3D <0x5e00>;
>> +			#clock-cells =3D <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names =3D "xo";
>
> I think we can skip the -names here in bindings
>
>> +			qcom,num-clkdivs =3D <1>;
>
> This should be a hardware fact (# of instances of this block)

Are you suggesting to update the bindings and driver? Both are a
requirement by bindings+driver currently.

(for clock-names I realized that even with status=3Ddisabled the
validation fails, so with bindings as-is even clock-names needs to be
moved to .dts)

Regards
Luca

>
> Konrad


