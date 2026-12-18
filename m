Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582653;
	b=3FmKlL4qo/jZJLgpuLxOCg3FRBl0YsnHcrZ54Q/IVaspIQ40T6ydfmVZ7l1yThw83WAM
	 4TBETZmRTgyAko166ju0phvareyJl8Zn903sWIR19v8q1SThIUoBpwdbnBpphtbKQvZ5w
	 +IiwWg+b/DzALx4g0GzbHVmFrwzNcS+IEgaaWc8zOoxYzv1vNIxUgID0UgNHb7M7+/G/w
	 0uDmVzXW+ZRzq/Vz/19I/zDSuSjxxDl/bCGUvgsNVG87dP4+fgo4JEIJ4B8+ZOBOxlBZo
	 caE9acZUGTeODCHme5rVEuzvxjB+dC7JigbVjdQyyuSDL3zavC0/eSdxOchD8yQAcBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582653;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZiPXAHjO0Der07hAQ0SLAYTvLdsr1Hr7jd9LzYR8i64=;
	b=ZrbCNiPCrXhqykVsfyYJvumf3T/DCja4rk5BYxLnQTh+VBuAXoYlV9bJXAIyvpugnUD+
	 +WMNHMH/D/VyORWrh2PyU+xLAyQFWe5G/4Rqy/OV44h+/vhKpR/2PGR24wsOhWCmPoU5A
	 +gShqmsrpoewtIfgK9565ViU0uwL70dNqA90t1NH9gVhHsLofJObfIqFC4T30epLQ8302
	 OcPAtGeGNdLHp7jsmvc4/mdHs+umfAaiTQ3hAM2rgX0+ctzepb4OVqj7LwVA5dFG3Swwg
	 Vn8eRnVuyC6OLuxvWIISIIOh5rlTgQQcuh8nxAiEnDZZWjLpFNQYkFR5psMqkyHL5/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqICUtLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AD7606A333;
	Fri, 18 Dec 2026 08:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqICUtLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435411F000D9;
	Fri, 18 Dec 2026 08:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582653;
	bh=ZiPXAHjO0Der07hAQ0SLAYTvLdsr1Hr7jd9LzYR8i64=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RqICUtLpHML3TnEBZqdgN4x42M6bpl014mqt/AdDTHDlLmryk5p/FtOrDD1yLZ7TK
	 pu+H1DYziPWmIbRz8kuXjK0gZIj3VkqB38wHOjCIIMw3jIIsQ2exuQZ0ZYD3kRJC6g
	 w10Qz3aVOHkUEzPIX3HKlzGL9b1bFo43tIGLEl4TBFoYOjgD1qOMDcozedvGcZ/kkL
	 /hxn8C8u+NkkM+XyOchg0gTwG/bGCXvQ5xRJm0OjAneJLZutN2t2cEunfpvUL/a6U4
	 NrSGtFi/sH16TBgMAtn3SI/BCkt9EXV4nNr4mIoeDlAxcAVgRNItWlYw52OdPMSCHE
	 B3zWXh6XWSSUg==
Date: Fri, 18 Dec 2026 09:30:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Neill Kapron <nkapron@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Vinod Koul <vkoul@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-phy@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, phone-devel@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2 2/5] dt-bindings: phy: mediatek,xsphy: Add MT6983
Message-ID: <20261218-dramatic-orange-manticore-abcdc6@quoll>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-2-0ed499698d2f@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-usb-v2-2-0ed499698d2f@yahoo.com>


On Sun, 13 Dec 2026 22:20:48 +0530, Venkat Yadlapati wrote:
> Add the compatible of the MT6983 (Dimensity 9000) XS-PHY, which uses the
> generic mediatek,xsphy fallback.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




