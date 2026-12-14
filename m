Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218820;
	b=UDkjjW1QIRJyBJ+Qyn6YXq747rcqk4capJm40UC0YRaUlmoboIrJxz/gahFfFo00Kyc8
	 tiufkcCUbWIlRHk9zA9doPSWex2+/+xxS8M1kaPjgMFZueq6fKhDh45nOfX3ZMANi4KYf
	 wSDxDp2G2V1QjRyLbMocE36prqmoKCCKy/JcvV3uatyDimQnaIvqARPNjk9rn9wVhgPYG
	 uVqdav4wt642JnR+I+NzIDnJzvRLdRmJnWnnaEKC/vWZixdSgV4UMDTeWCc8XYDBaVhYU
	 U7rad6U6DPtI0Trj49/U66g/fai+xIoLuDgfeZN/Hci8MgduuGCBzwyGaH36rdhOKsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
	b=xeE6pJyfY0kxDJbkNwt251S9iD5DsB2MVunZK4VDAuqCsbzQ4Q+OQDrGqc24S2SPP8me
	 IwQ6Eruo8zBQw9inpcIBgk8oOvKc0/GnDSNnD8NQ/6qLUz5cHkZIUoi/92Mo4KyE9S1r5
	 W0WbjV/BnrrBD487hW/6GVG+2kY36BJz3V7NXnKOXZSDkIZmyJsf9qaueQg+j/hMU6gnq
	 V7OetYUQa3sUGkdr2aLFkZvkqxNeU4loW9NqCve4YkfGhuEMg/hWzLwAxVBcqcBkzvWzU
	 2M8WJ+Ey6rFz59UE98QiMb0VoXm8Q3AXGWsvWuEhACyHi0KiUt/NiAya1w0scH3RXqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbeLcNV9;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330E1606A327
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 03:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330E1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbeLcNV9
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d253bb28so27437106d6.1
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 19:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218819; x=1797823619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
        b=kbeLcNV9ghjH7akuo8w2egt08XV5BsS4cuBt76/Nbdwa+1QVsbR45z9yGqV0J8gwRl
         PVriAVqgRNCmlKVVwdZC4ab59bxfV278WgzEA5S7XoOUQ5X3qL2JS0kiSQcAgN8NWJFm
         JOOvcjpPGSdwI2J5zxZCP1Iq4U+kUUZ1Pc0AohjEb40ThiycI7vXNpNKBonCPv2mg5Pz
         Q2KmypZH1zsVHYZjZFNZqpHVfIKjM2U8J6m3QR3iXLOc+290fmTW1FCbfKEw2/bjMYBA
         3CSOOTMYOb1k4ncy72uPKCV+wbMf3GKz3WeIfS6UQiSGCsG9ZngTdQnuru9hiZuu4ogi
         dOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218819; x=1797823619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
        b=PSTDEDs+c5ONHjKRGFSb5hWdYgiP5qZdhkdOsTgg1gVwTBsr9bP2F6yo7pYsuRFnv+
         kkXE6ZeX/CoobOPfY6mrhh6n0pVST7N+QE5G5zdxniOEyde5mZrCvUP0H/v6I+bfVuCN
         4QfAkjW/HGnwnBKootcnrxxcN76lhVmSu4KDwtoba7Uz3dt+JveXGLHPcWUXK00R7vBW
         ZqsEBwZMmK1VN4hyKTV04x3Ejg9bPhPc2wCp/lFLhboVOaj/G54r1T0glrkqGt1n0yS1
         kBg6Lgnyf6YSKinJoQ4nxFp8Vc/yaSzj4lw/jcBA1imwVckp28SU8mtpi3qGI0pFmOMf
         HkdA==
X-Forwarded-Encrypted: i=1; AL+hErGzcb49rU84VLSD3A8KvKYLq4DLnLwlMeUYG/JnIh6X+xdwBH4KqOC4euhIwilUmpExrMouSQbAFIEBjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuRwYQSVhYwrP5tSSj/WMcIelXb25sce6HfnYlfUY2oBoVLgjQ
	oD1Q8yTiotI4Ex9ph2sfiKWif1fhoMgE+vdFq5tbEgAiITO0s/12MGHz
X-Gm-Gg: AZFdTZfD0HD2tB4p0GbgD0mEDoXNl6KH/nTZm28Br357afdrIXGfIr9wGaw65Us6G/Y
	eROOvtS8QGCR8VHmYzh2VObfhqfJJylxkEUt7Fj0yqmouk5GCkMZMlrvgRnjV6Kp7PuV4nfUrIZ
	/3HX5E1NExZVfasTwnADecMuBIoKwCAUhl2BKmyk51srQnfSHP9w2CwOpGsVTpyrTkYVDvrtcDh
	MP6Kl+ZmRfKhkVONIr7H3cicgDFiVKS5+Qi6eSprUYy2XaC8CnHr4RcKaHt0woNrcV84QK9nVa+
	AVGgZ5DdgNOiqpR3FmsJKuCXw0tEPNh0avQ9tmJSj+8mzYWxVcq6OdH9KnaX+GtRQmxdcKA/VOW
	mXLKKftg+rzIxR5ko1j0WM53JXwXDoD7H1XDth8rQK9spaHxJFvJqXmIHY4eiAhKtrXE0QQ9LpE
	a2Gaab214djrJfuCNMyjto5KcrFq90gE+aR3yIEP6UWb1eRMFUxI4gKog+stTEIvadTdW5Tf3af
	VkyIaucMGdsL9P/5LnsrUJTKUM60pjBHeE1hAjEc8p+dkrUbGSZjfrwFQbgym1mAqcQ6LgE44M7
	BeFEqQQc+IkYPceUFp9BFDHxmLm0wcqe583eGonUog/6cTMuEAcfTVHtUKQ+vXL+0bD423oK+sH
	/itdONZvSj5w8z+TWseAQ+82IwSZS929413sB56iAtsta8EJ7UfenXLeMvHjgJHLMv4aLEp5qjw
	==
X-Received: by 2002:ad4:5f8c:0:b0:921:bc70:229b with SMTP id 6a1803df08f44-923fc19eb87mr109979436d6.14.1797218818908;
        Sun, 13 Dec 2026 19:26:58 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm26270716d6.41.2026.12.13.19.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 19:26:58 -0800 (PST)
Message-ID: <59899d31-c6bc-4243-a40d-3702081bf75c@gmail.com>
Date: Sun, 13 Dec 2026 22:26:57 -0500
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
Subject: Re: [PATCH v2] spmi: mtk-pmif: Acknowledge RCS interrupts in the
 thread handler
To: venkat.yadlapati@yahoo.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 =?UTF-8?B?TsOtY29sYXMgRi4gUi4gQS4gUHJhZG8=?= <nfraprado@collabora.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 phone-devel@vger.kernel.org
References: <20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

Thanks for sharing the patch, I used a similar variant for porting
Moto Pad (2026) to mainline and yours work on my device as well.

On 12/12/26 11:53 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The RCS interrupt handler never acknowledges the bank of a slave whose
> interrupt it handles in the SPMI_SLV_x_EINT registers: the .irq_eoi()
> callback that does it is not called by handle_level_irq(), used for the
> child interrupts when the RCS interrupt was added, nor by
> handle_nested_irq(), used since it became a threaded nested one. The
> bank stays set after the device driver has handled and cleared its own
> interrupt, and as the RCS interrupt is level triggered, it fires again
> immediately and forever. On the OnePlus Pad (MT6983), the interrupt of
> the MT6363 PMIC fired 100000 times in the first four seconds of boot,
> until the spurious interrupt detector disabled it, taking the power key
> down with it.

[...]

> diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
> index 36329eec2bdd..1ef94ad1f58c 100644
> --- a/drivers/spmi/spmi-mtk-pmif.c
> +++ b/drivers/spmi/spmi-mtk-pmif.c
> @@ -528,6 +528,14 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
>  				continue;
>  			}
>  
> +			/*
> +			 * Acknowledge the bank before the nested handler: an RCS
> +			 * request the slave sends while it is handled is then
> +			 * latched again, instead of being cleared with this one.
> +			 * The interrupt is oneshot, so it stays masked until the
> +			 * thread returns.
> +			 */
> +			mtk_spmi_writel(arb, pbus, bank_mask, i);
[...]

The comment is a bit long, I wonder if this would read better:
/* Ack before handling to avoid losing subsequent interrupts */

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Moto Pad 2026 MT6835 + MT6377
