Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052126;
	b=RGwj/i57gBqZUHG6j1vWSDBDB5Y3az0Fmh1oK9nEuzXWFsm2iJsXQWwPK5AXJ1eCqJBY
	 urgt2KPc+mDTj8dybtcq0uJRS+8Exm23GbLNDMis8+s38r59Tr8skAtfdCCsSPAHRv0mB
	 3dkugm3+tokuFZZbCVBK6s3eRueSnl98aQeabAH4/E7z1FC35um3IunJzU+tqmu/uYTKl
	 yA2g23GHLPT5q8ALoyCtP+y+BDQPrVJJMoIUnEyY3UW32f4BI+9C4CKYo8JmjVJRDnBw7
	 SArOq+45rC7aN7U2fctOpb1kfDBLmyRKTlElPQdbH+tdI3nQD5ON5NoXp+QT5YlV/RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
	b=UX/Muyjjy08nfB5YP6F3WlaMOabN6B7evBTRwRoN8Z39hERyT9iq2cqWJ6JmjtqhQdRV
	 PqMm02ivraG3RVNkeASMPcJpYbuFvG7O7TEdz1s4OgZSkcMUZfIK9UjVSFFinEt0rvccv
	 TPCx4dbsJV7qcvln8A1+j49ae5Z7CHgSpunlcIyqg4NHvEj6M6hwHPP509Co6i6mTpZgx
	 i8Ha3n9NRbj4FaBddkrlwXrLDA9HQF88amJfch2KNDJNfrWLrlbb+Ft1n5NEfnar0PKqV
	 ViEEfAYT/TQXn5tjpzqMKhgxt5caflWyqlOuR0suqK+7XJ8sOpf70cqE19pbwAD5oOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF57C606A33D
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 15:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF57C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ab30b3212aso86355891fa.0
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 07:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052124; x=1796656924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=hx47CPH8tywz+i2N6ucZRLDlORkzFGXUNgrYh38xafnUP5gpc5sJc+v6zlS0rM59vF
         9EU7zyUd9P1rxDGtPUE8K/SWfKRdefYZchwtH7BXqDvEtwIGFlDWaJllkoLeo2M83o2p
         plPawixPfssxWpSw6hbr8cgP7AjwWdqALGIT17V9+WI1LQF9rxWeSbEMOtvpajM4vYvp
         dn93ylW3lL6BBcJotfMiGLUMyOIWERTHbPL/ePgvZwjJ71ljsoxwqm1Q0jR9GBBOqhKG
         7WfJKDmHkzleML70sVzme/Nf5YC/Pez5rr9c7p05i7kiKPT2s9SPCVXy1e2s1n3z2H41
         HTOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052124; x=1796656924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=vpy1lR3ZnZLXL+cns3C4F/sCHy76tsqbMzbUPD1vaMsLMKz2c54SM8pmnFoIdDE0qw
         WvsJE0rKCJ9aIcklgayEHvmNHv/jGUsDEuupEFtUSap9VlXWzpnk8WiOsDXMdyjK9/Jb
         Bvfq7stpZkRkPlZDb58F7YsEHg4sJQhOCfWpRNkKrWhs7dQZE4riBkry6a/HgTKTXgY+
         4Q7qMKCopUYeNIcqJfulEr6+lKB/luhSmQAFW5qPh4fNeXxrviKhnwgIYpyIG2d/fhp3
         tYJ7wEt+M2L25zgQs3nGhJ2BjlC5Eha350YWfdngDVEB21OFQ78No7XXKstqtDWTAWjC
         I1Pg==
X-Forwarded-Encrypted: i=1; AL+hErGiDqLB6YW8OAb5t8CMa1P40lslzJ0Uk5BJFdXARPMfIh6AFAzctZ8LV6xSu6nN8zHIRoc2AojMtFhVkA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+feVIoSEJQqijownaK+m46NszNgdjX61SYe1zTMJCS2ccyuH1f
	F6xPCjGrvKONKmc8q3iPMRvlcORfcSmjxJ6ZR33ixZUZPSt3D+d8YtUO
X-Gm-Gg: AZFdTZd2OF9AwdKAa6VGH3aDU0mdSu7FiJqmcMPdyOPmJFbZm97A0egewaFZJIYBLym
	AWq5Qg9kIKQmTFaWqhXwsrwGvaBRnRF1rWIWlZJzsbSOgGwdwlm5sKj1vqr6/yd1/Q2vbWLlh2x
	rfMgnx3ajl3X+5RBthmufSfCgcowOJgRYBX59ena3XTVY5Letgrfb5OYPCoFUmI5jndyhJe0TJq
	mihMWI4bwcYH8vt3aR6X9CRkxgdyEBrhQg/hVq8Ixn7WNGj+19sP+xfK+vhk6ak1tNCjK79xJi8
	Mx/0EaEzuIzF9uukoR4aXzVPvrulHA36jaAPakNSWmXI2IH60/VnXU8vPT1SFSlL0mHNi6QWq+Q
	2TEUW4XDxsAPUdz0bLV9iKfrCbL3OTc7e696g7Yt1mAOMFmhV2MZjKVkwUxU10pDqL6tSDJ2RXz
	NZzB9e/wgZeCFw/KBojL09PcmAXztLlSGUBsir4vn6YxrfJCza9lHQGEpRceb86H9jcCzCWcVwk
	hUQgumC4eEIb+fmrP83nXl+c80hpUbvEI9e9XeE/NYmd7SaQz9rHWfegBmEd2ApyvbyLmtvEfXq
	wZnWWC3TNmq9qKZ5d3nyAHBW7JjK57na/UBd+vwyZzo257bmvyPRQD6veRaZSewz+qsZHs/IPXx
	GoOb4CJClySWrkiCiubgXN7yhTZaJKEMrBJRFOdIZnMF57ZxJRsgys6kj9dGh+X4dGfwTYMs3Tp
	2IBoSBv57X/oxZr5ScV9xS/r+4kjVD3vmlMYQmrevch/P/gDSxij60
X-Received: by 2002:a05:6512:31c8:b0:5c3:3ec5:8edf with SMTP id 2adb3069b0e04-5c33ec5910dmr4202843e87.56.1796052123758;
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 8/9] arm64: dts: qcom: pm660: Add haptics node
Date: Mon, 30 Nov 2026 17:21:57 +0200
Message-ID: <20261130152157.1120287-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 01:13:55 +0100, David Heidelberg wrote:
> Add the haptics module of the PM660 PMIC at 0xc000 on USID 1. It stays
> disabled until a board configures its actuator.

Works with this node enabled on a Lenovo S5 Pro (ERM motor).

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
