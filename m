Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420784;
	b=ZTuTgRyj7PYS+4K2NuLajgfFzD5Cl7MDTN/TuUbRSSbcVZ/Pp/gtTtaiYaGVN4Sq4Dej
	 G+S+yq+uTOXfaExU6dBaiq5taeaxgf5lIiZRcpnQM5PWTkPxw0q8YJnaRMT0MQQalqBze
	 NoXKkXEB1WaCHyeQ0QC+XGn66bIqUHUl1OYTDQEw4uWiSB60sFcIQWf07QMvb+aLgkwe0
	 bmyVSkSj/PxWiLMEFFvRyh7R1DoudhV1vUqWs8z3MO+Wkf/pmy6W0Up281345ZSLDjc98
	 19JT4eJBU2QihDCMFXblXYFX9581FKjm0T3SXZMsUvM/qgZwslT8sqL/YxWOsixJKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420784;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WfjB6L12iPOrJchxvv2ever0au2aO1YsXUic+5RtXxo=;
	b=tzeKKKiK62PPqCfl3xclFqa7xIDbj5iEBBt7M4DLSX2h8rBAJnTdRadY9Qlv/YnnI7BK
	 MO0Jv+XmHgBJ1ju4be213g4DjKS80YwfFmj5C55zJbh0APMF9E5Q06fWgTwO0Bn5CzP5+
	 thUIIxDd76tx8xpH2kUC3gPh35fXErgVmUReG5cZIH+6+YToKNcLR1lSoyb+b/iLpglPl
	 rKDsgxVrWxgnj58zvcIDqh0NrmHQEsFR8/IZWwh0twPAtGj6QUeQAv7FlYdAd9du4sITL
	 2mAUvc3WTgmtfMgPcEyAsL/2m81xIOXQ6b5Rf42LTOkcj+Nr8fRpF8q4rAHQy88pwkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evTS1Ut9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB13606A332;
	Fri,  4 Dec 2026 21:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evTS1Ut9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F84D1F00A12;
	Fri,  4 Dec 2026 21:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420784;
	bh=WfjB6L12iPOrJchxvv2ever0au2aO1YsXUic+5RtXxo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=evTS1Ut9XGdMxWP87NlOuj5hB8khwmmKhfX1lGKeI3UQG07HKInC3+T7aOguLiqHI
	 KFbC36W5HDFzxReqCcyQZC/IA17PpPzOfuC4RxmMyLwVyugy0lxmkFcYvLwpCCcNEF
	 4Nr+CK3to58D5rLH/H2W1+0LGafJaHhhGH2txKm0NyNHdzwu5iuPNXjjteYeiCjY/9
	 AWCFfbAv0CuxYE/WhP23ogPz0g76D44CH000jdRgcchN8bZZD6Hfc07XwbxK7yrD5Q
	 mTqeSVaOP1HS1sftlRnnGRD6793khXB7ahu1B9nfz7o4IKgoelc48Sv+BrU9AhpqTQ
	 bBeILwbRMqz0Q==
Date: Fri, 4 Dec 2026 15:46:20 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: erebion <erebion@erebion.eu>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	phone-devel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
Subject: Re: [PATCH v5 01/12] arm64: dts: qcom: sm6350-lena: Add flash LED
Message-ID: <axM0l9pKpBmsjAGD@zenbook>
References: <20261116-pdx213-upstream-3-v5-0-7318a19806eb@erebion.eu>
 <20261116-pdx213-upstream-3-v5-1-7318a19806eb@erebion.eu>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116-pdx213-upstream-3-v5-1-7318a19806eb@erebion.eu>

On Mon, Nov 16, 2026 at 11:50:31PM +0100, erebion wrote:
> Add a node for the camera flash LED found on the Xperia 10 III
> 
> Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>
> Signed-off-by: erebion <erebion@erebion.eu>

Please use your real/full name.

Regards,
Bjorn

> ---
>  .../boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts      | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
> index 6e2bbf4f060ac..4d78c500d00d3 100644
> --- a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
> +++ b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
> @@ -4,9 +4,11 @@
>   */
>  /dts-v1/;
>  
> +#include <dt-bindings/leds/common.h>
>  #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>  #include "sm6350.dtsi"
> +#include "pm6150l.dtsi"
>  #include "pm6350.dtsi"
>  
>  / {
> @@ -302,6 +304,19 @@ touchscreen@48 {
>  	};
>  };
>  
> +&pm6150l_flash {
> +	status = "okay";
> +
> +	led-0 {
> +		function = LED_FUNCTION_FLASH;
> +		color = <LED_COLOR_ID_WHITE>;
> +		led-sources = <1>;
> +		led-max-microamp = <150000>;
> +		flash-max-microamp = <1000000>;
> +		flash-max-timeout-us = <1280000>;
> +	};
> +};
> +
>  &pm6350_gpios {
>  	vol_down_n: vol-down-n-state {
>  		pins = "gpio2";
> 
> -- 
> 2.53.0
> 
