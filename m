Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804820;
	b=QRge1BwF0AvkyecohM7xQYjWh1c82r8TP0NsqyhPRwBudsWmizXxoSlR9bIljvrHfzuP
	 E/oq02xOTSYLJMIdzucoAqSRdmJ9xF8G3Dji3HsL1uFnPFS5iQRM/xkByznKOFioBr2zc
	 RABj0hb19sN1b09jX2qzrL3FEb/wS1Z/Iw+fQiI3rbwFb1jsxjcL8KU8/zFiYoSFeN7U4
	 tn61SHoB54q44eG3ZZZWzrzA7U1xErz8hfm0YVXyMzbWRps0hZHh/5EC/18IL2KFWxjrt
	 nmW/WGaoLFCTvOcZwsvHxnjlLZoNTYwBqR0TTfvJf5XTwsjDiYbfKsKcgTUyuptpQiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
	b=Tb49R6zKngmRRS5zsnqUwwfkhIyCbdAPpAeK658ve0ouv/nWS4IXkfjB+yQxdotYAX8Q
	 7FAk4gaNOBjBo0zfGmFGw1NcePiafZ3pAcdyRGZ2OYHWBMVkeiKAeIv4Y93OI304OhC0Q
	 aIbteQup3y3Q1CSFtiD3PE7ozgbI0Fg6fLLkpsT9275vGl1yCGxynO28LFoYWYLVp17FK
	 tjSHQmxWzO5zZ6znBrFeuc6nMuKJ7A3s3nADUUVBNN4EyI8qnnxnlsLOY6cEa+ihXyDpM
	 KzqbMiRdoxN+rPGgGx78A/+M7n+yUaTcSqWo8w/nk97/8BbEmBaYoBnf0Jn9X8hyMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=N7ZdPxPM;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F191C606A330
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 08:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F191C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=N7ZdPxPM
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c554563b826so137140966b.1
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 00:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796804817; x=1797409617; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
        b=N7ZdPxPMtynlYCDoY/h1z2pm50si6WQEpiXpRJ0Qj1crJWzlzsfq2y26UNhR+uhQBk
         Gt1+Wnn2eo/SEvMVbtrGTz5PGpFMrxmZlYhOO3UpDUAYPhzaOsuOXBJE1AlDdhwKsXJT
         C61kwx2miqshDUcbbPTEitzLSoxpMIW32vmaWGsTbKjKB90vGwyJFGTdBBFy52jw1te7
         27nA8kRx9+VFdom7XMj0iismgC95ZX8fl1u6R4OCFpS52ecCEUuhImo4+gudzt5dFrF3
         /Fn3I2EGZg+jOwpoUktCf7lH20E19FWsdbqL7NdddU3Teb35HFfWOeN/J7ZzGsGwB/qx
         t4PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804817; x=1797409617;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
        b=FLmm5t4WISy7rCDRk7ePRZ9Gu0l9u2LNtGrBCVKRKzWd8Ux22lU1xWMIpxvKk2OVDN
         Ovun9jsypfVMqAUjNfB+LzZRFrJAD9JMu/HY6R6QoPQLLEB1wtmRFpkkqVw8v4cWDeaF
         6I8FpeL5F4p6lM+Dr0FEoW1WX2ZH1+r3VdfLgRcGuKxmYDvzRAw6XOFBq3apco69xAmc
         aPG+5xjpColhbzSuMiFr8bfmyOBSrB8gNt0fBkt8VmBeQb1Lhn7vtIV5YLepV8vcmh3A
         qyHWiP93houvGRAZ/mucKPcvbvvaAO/qN8GrGCeSlN9u4lszu5jzTbLC4Ozg+P7ZizX6
         A0Tw==
X-Forwarded-Encrypted: i=1; AL+hErHlsrAtiD+0vYiZIJQKw4k/myNIL45XK6pyk+40vSfoYIOkBAs6XIzEfHx+SK23DHSl8XAQcTZvL6FnBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvF2pGizdAMGvpkr0D4fTjJm6urP6jdXBwKlfOSvZAKvc35Hjg
	HAqynirUiZNhWzqjB6fH/j8xINhOnvoNx5KQ0N+GZBqzDYfVVroaBTP0TNCVqLAX9/4=
X-Gm-Gg: AZFdTZfdS/F49xkSPu6UYXXvswjkqhm86K1P/ITAcE4Kmj1/wSV1BcE55LBVZLD5A0F
	DnvUMMm5A88stdA9R+ENcCMnz5yzllnUQcTzPBxQVgpFJWKE3PmiIIpKUvk0bW5u5399cOm2SRK
	nyqZmB6lBxaKVBmUitmfG0VORYPZQSuLT7lfFnjEI+h/ak/gYJqz30O/rwLQ+MjQZ5qaze4i0qA
	H572RSAnfOnaz9L9Q0LNukiSUy+6BAXO1PH2NGA7DpTYJdz9xrWiSyjakCqd0i7qPJjrqT73u8R
	wOKQUQHq/2LVAYskykNr1YE0BnHtUtgXViQxZi1VTWnkel31oUFa3h7P+0TQTK/T/ZGR2yvw+iK
	C0i6/w/Tk0U9mKF3tpE/wt4rFh6IO+DP1nGOJlJ+cBEslvxyoMQAmVGbCWpjcjFgkq0vqqrcKNi
	wJpXIu2FQY73A5rCGepyilVFfnqGL2RVnTa+y0b9ItMbrMeVb50g0PISFeaLJ/PNcDdBy0ewVUD
	8lTrJza+qhdNkTO+y2OC9u3yNo38MFd+wX0oeo5Ocsk/TuwM7DEEIP4GPEgJybhlgBxsLv41Ha8
	/YHXCLrOaF95m12IbJMAKSTsBtLeXlVYNlSSS48dAOlIA+rqamqfPbMJ2E2ufFFLM0HhKQgGrA=
	=
X-Received: by 2002:a17:906:d54f:b0:c55:88ad:b4 with SMTP id a640c23a62f3a-c5595995b34mr163739866b.1.1796804817422;
        Wed, 09 Dec 2026 00:26:57 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm59087566b.34.2026.12.09.00.26.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:26:57 -0800 (PST)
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
Date: Wed, 09 Dec 2026 09:26:56 +0100
Message-Id: <DNG25D9Z31SU.NWOOC9E85025@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Bjorn Andersson" <andersson@kernel.org>, "erebion" <erebion@erebion.eu>
Cc: "Neil Armstrong" <neil.armstrong@linaro.org>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <phone-devel@vger.kernel.org>, "Luca Weiss" <luca.weiss@fairphone.com>
Subject: Re: [PATCH v5 01/12] arm64: dts: qcom: sm6350-lena: Add flash LED
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261116-pdx213-upstream-3-v5-0-7318a19806eb@erebion.eu>
 <20261116-pdx213-upstream-3-v5-1-7318a19806eb@erebion.eu>
 <axM0l9pKpBmsjAGD@zenbook>
In-Reply-To: <axM0l9pKpBmsjAGD@zenbook>

Hi Bjorn,

On Fri Dec 4, 2026 at 10:46 PM CET, Bjorn Andersson wrote:
> On Mon, Nov 16, 2026 at 11:50:31PM +0100, erebion wrote:
>> Add a node for the camera flash LED found on the Xperia 10 III
>>=20
>> Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>
>> Signed-off-by: erebion <erebion@erebion.eu>
>
> Please use your real/full name.


As per latest versions of the docs
https://www.kernel.org/doc/html/latest/process/submitting-patches.html#sign=
-your-work-the-developer-s-certificate-of-origin
it says "using a known identity".

I have met erebion multiple times at different events, so I can vouch
for them, in case that's what's needed here. And they have their website
and everything under this identity.

Regards
Luca

>
> Regards,
> Bjorn
>
>> ---
>>  .../boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts      | 15 ++++++++=
+++++++
>>  1 file changed, 15 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts=
 b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> index 6e2bbf4f060ac..4d78c500d00d3 100644
>> --- a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> @@ -4,9 +4,11 @@
>>   */
>>  /dts-v1/;
>> =20
>> +#include <dt-bindings/leds/common.h>
>>  #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  #include "sm6350.dtsi"
>> +#include "pm6150l.dtsi"
>>  #include "pm6350.dtsi"
>> =20
>>  / {
>> @@ -302,6 +304,19 @@ touchscreen@48 {
>>  	};
>>  };
>> =20
>> +&pm6150l_flash {
>> +	status =3D "okay";
>> +
>> +	led-0 {
>> +		function =3D LED_FUNCTION_FLASH;
>> +		color =3D <LED_COLOR_ID_WHITE>;
>> +		led-sources =3D <1>;
>> +		led-max-microamp =3D <150000>;
>> +		flash-max-microamp =3D <1000000>;
>> +		flash-max-timeout-us =3D <1280000>;
>> +	};
>> +};
>> +
>>  &pm6350_gpios {
>>  	vol_down_n: vol-down-n-state {
>>  		pins =3D "gpio2";
>>=20
>> --=20
>> 2.53.0
>>=20


