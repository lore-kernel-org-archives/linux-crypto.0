Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830359;
	b=zcKLjgMvui21oZa42muWmOfm3tKNzp+UAz7hOkqGV4zHv+L0zhbqeUOMynOG1+SF+ZUE
	 QsH27NgrD3mRDmXc8CZVkg0V1CHxIHQo2f5Rj0Fpoa7xVs+/qTbEC/XW6pRD2zqnVC/A4
	 rWg81Lmb9ZSDbGcwSxuCplmIhtL5hCKVB6abT1YhYJEOgPM/1tf810QnMEV6NJSUfGAr2
	 GMNKVmzlLfOIj0LUE/Jb1jeRrcLeELQcSRJkcpvL3R/iGsG+26Upwkk02fQgF/n/4O/al
	 lxUNwrzzkC/584Oo4s/UvhjbJdQR1hcpta+VCqeRKoMqkuMKV3vsyE/7hZ0BWPzqQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bv2D4GmQcCrXjZEqR1tkNvppIwWRmI0dfuCYVjaRjyg=;
	b=15rXgB0B+4qmBNqb+19MK1YRHN+CTNy7lrCcoCfspshZuJbcmDe6Ep04orX4NMU9BiQe
	 +V5cffKJiffIkkd3m0gUeSHJfiV/yOic2/JzO+7ECWlsxM4lOKZlArqKnSnjNYWsKSJ19
	 XfMrVTk3ZUch82P5CqS2mypgRFMXZ4a2lRfmEHZ/6qb0VeQaCplPK/XtrnI1Gp0ubBrmW
	 aFKTgQAg2JNdp9L7GFX4mxHs24MjY31T2zdm8g7OcTVy9Y72Fj0inIqqdXyrdY5LHPv6O
	 auCZ0PpS+7Eh6pMrMqfnShNv++7sGon2CbeiY3dglgxKgvXlOaaF3ayQHhjUWYc7wxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvVsE6kT;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D15606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 05:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvVsE6kT
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2181700f8f.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 21:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830358; x=1798435158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bv2D4GmQcCrXjZEqR1tkNvppIwWRmI0dfuCYVjaRjyg=;
        b=rvVsE6kTkCz0osgF87kOTxufzwCeiADv3tS5pwK2PPTF6MsGbwbF4nyxTb/KyHEabA
         8WujdCI++yh+mcu1f2xUFMPBhepiSpBG3qRz/AciRzmc/7zGaiG0gG3TTelYY+4EcMx/
         J3eQryNVjNmVhS0YSiYc/ql+YS+hMHJhVPYABPn+49Gfj8Xs1/aQ1cif7admRQwIGmKp
         v2ryCFR4/zvMgR36FlhblY92YmRpd063S+EnxRpQmmwFPu4V7tctvv7ZZtMf9hQyeNg5
         B8KExEn/dkzn2Bc2XR01ZI71kLRCo0BB4iOswq6mERCX7brOa65K+P2iy6NaLskSh84+
         Ah9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830358; x=1798435158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bv2D4GmQcCrXjZEqR1tkNvppIwWRmI0dfuCYVjaRjyg=;
        b=Bmivd3KWotvYTq9PX3cuzFDhlGQakP/2ejOvNzBH9Yrq1yBza1Ot3ogwSM2eDY0b6w
         4Rsu9Qmnq2oEZkCATEd20oQY2aw/YKM34ZrpyhPCJ0Dt0vKcx1YUJDn5ZCpA1XLFN/L2
         OyT5n6q1XjcyucZQOAGxmnKKid1hvsReXTy+DwP0Evfzmy252uwaQwG+aGlPttqjYVBg
         2Bt85A9VVR7mtNyhHnMkVWPNVJ+SZVEk3HSSkLBDqJnKhrAJnCU5Y/vRxe8+7iC8a6I6
         o7jT4ui87xNoy5mPkawQsLX/8RtnwCY/KbfzgS/EdKG3ssZAlJqDsyaL+0gfHKED13Qk
         HPmw==
X-Forwarded-Encrypted: i=1; AL+hErFxL/WupzekwtumEa38yDXvuDRQpa2DF+SUx/dulw0db++3dBR2EhAWkqThfU+RpWhjkQ+3nQfmCrIiJ6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmm2Bsj0/8bisEegaA4FJwehyxthCyIjdRKEo8wHbFLfhcEFCA
	C8QhZYZlShGhGjaajF3eLIpZtdm3dAadc2mvBCMjyibdiZl1ktBlWPOLdkbhVgvS
X-Gm-Gg: AZFdTZeAtpXlz10Wb5HrXb0FGqZRouhxJktAuUshH94gwnRIR8cBn0PzJHRLAnvU22S
	rm62rP7nPBI+Wtm89byqmRCJEySUIpbKxrL71lFxxpiTNd8/ZyawUNImx/vMNXkCqTOWdvpWJBf
	w+KTTGoUouNC0yaN04AdPO5UFKTpru31Po2yz+71UeLIbkTe6lrNqJb53uKGZVsda/W17hlapNo
	ZpbCYugJAeSCEzqCaz2qSnKJGcWAnwGpRqw8QhYgS+W1w5hqwT7yrYeM5PoaEUNhlFQZBSIWDqS
	elbAshG6ngP5jAX4jS6s57+Z//Hgeudqn7zOpe3/JVEJGUV10Mf7Mo5eu9XAg+lwtkObkgeQcwM
	Y1/xviTCkhplKhMXdc7MDvnPVfUSHxfwcqqiH41UvccRxovPj2vguIf0NLgsZrdhClWRMj6wtjM
	7GfwL+P05YgpTlAKabd7s8D2mFgJZwVuL2v2fcZS8OjUGiBE8W77ABhErB2+QKT3jgQsZ3fXpiw
	qk6uMTb3SjyiBMvtK12dbJBJb8acN1zCf3NYrgitaY3ORwti1KNsIcaC5Fz1yPDCz5Vhg3SCdyn
	Pq74yxdTsxOOTCOvVJQxcFzwRRSEvDAtJrRSY8RcsX8753LhJMR7pHZaSsBdNoT8k7p0dpYgir1
	3EZwiXmctFIgOOOSSeSi5ufYdRspcpgXul/+tWct3KdstUdLiNuGSLqdnqCjIpNenIFOqH2gvJm
	6c206RA28FDQWyno7tBVvSYAcg3TcqE7nXuLnoowQUD05zcapNyQdOsOJtpkPtQkBQWWfjBftyv
	a0=
X-Received: by 2002:a05:6000:26c1:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4eef5a4a031mr8938693f8f.21.1797830357650;
        Sun, 20 Dec 2026 21:19:17 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-dd42-3097-e84e-c465.ipv6.o2.cz. [2a00:1028:8388:a84e:dd42:3097:e84e:c465])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm14475533f8f.4.2026.12.20.21.19.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 21:19:17 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Thorsten Blum <blum@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Marius Dinu <m95d@psihoexpert.ro>
Subject: Re: [PATCH] crypto: atmel-i2c - find the bus speed behind an I2C mux
Date: Mon, 21 Dec 2026 06:19:16 +0100
Message-ID: <20261221051916.16280-1-pepe.schlehofer@gmail.com>
In-Reply-To: <avHVv4LscKrE4b7K@solitude>
References: <20261029082616.53365-1-pepe.schlehofer@gmail.com> <auieEHLkx76881ZL@solitude> <20261102170141.54660-1-pepe.schlehofer@gmail.com> <avHVv4LscKrE4b7K@solitude>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 09, 2026 at 03:34:01PM +0100, Marek Behún wrote:
> If the RANDOM command was the only command the driver is issuing, I would
> simply make it so that the device is put to IDLE mode after each command.
>
> But if there are other commands executed, maybe the implementation needs
> to be smarter. Depends on the commands.

Hi Marek,

I measured it on the test Omnia from user space. Random takes about 35 ms
after sleep and 12.5 ms after idle, so idle does skip the seed write. The
drivers only send READ and RANDOM, plus GENKEY and ECDH on the ATECC
chips, and none of them needs the state that sleep clears.

But a single read on another PCA9547 channel wakes the chip out of idle,
and the watchdog puts it back to sleep 1.1 to 1.4 s later. Turris OS has
I2C traffic about every 2 s, so idle saves nothing there at one hwrng read
per minute. Do you know what polls that bus so often?

Would you rather use Random mode 1, read the chip less often, or not
register the hwrng on the Omnia? Herbert has already queued the mux patch
for 7.5 with the stable tag.

Josef
