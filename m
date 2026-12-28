Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455946;
	b=KTUuAfgq4v5xU6PoW9lxXduU5FXoqzLQBAkY/vEzk5+C4502B5esy2HL9dKDIR++sM/B
	 VyMhNZ9jryngbxL1D6ujywDBA8xx7wq4BJskeGiZF3Pz33+yTjxwL8ZiiFvFCsMlnW0Bd
	 Y/ouqn6vu7+5SGtaPiRBWaxg94W6pNBM5tgOjh+/+Ta72lnR0VdB3/NMQYf8x9nB1yGEX
	 p5CsEWRtSTegbgJiMfJnbdp56n31OTd8IB+bsveelUqjUn60LTlMTIZVzhREHFxN7G52h
	 mbbLYnrIEhTdyEqS5fkRKZmtllOHEIWRELLu8/wbKuYh40hyuMfpifYrZDbYIu5AYOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6C9TSEIq0c6OqHymYLuzIhxbapxSBhm85ml4hnPf8wI=;
	b=khpBqXeQgxwflEH9jVQQyauzx/SmaofXRtSbLRvYj1D/Rv4w4C309Ur91amlqKC6rOlA
	 yvBfb5G+V5GOQ10e8/87TsKJXw1xGOsmvW8v64MwrsARZJSXQpuLp9Won3qpYQu6VIyDl
	 T4yyax6r0BVRrbjVqAz571IbVWPdnL2ZA7LdRWj1qgf7wXendJ64aNTG5BoK+r83DJiR1
	 yyq2ddjOIqtJhgri2Gu8VuVSid90DPCHcpQjoRIuBWemvMnBOWB8YT0zRxmCtO5asoxlt
	 zYfNZOqUO+KVarQq706ilEMiVY0mik+fnnE1F9MyfXbvY+PwGNT+ByVNEcOyuTJLW/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJ+bEUCB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDF2606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJ+bEUCB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449A81F000D9;
	Mon, 28 Dec 2026 11:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455945;
	bh=6C9TSEIq0c6OqHymYLuzIhxbapxSBhm85ml4hnPf8wI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gJ+bEUCB8laON5Fm0iraJKKpM0NgpMfPEhXtmRnLxpwycTqGj42dlGGqC5fhbeIRa
	 hMv+wekyHNMQ6AIbLW8Z00yhBeXeE2wal8RaCu+dRTNKtlwXUs+bwVHlRC9Vt9KObd
	 1zf5VrtOtS1D/nafxhUNcvskrkEgPhU90zarzDLeBFMvRhEdrvIjpIq1JmPBivdbmz
	 1HwRW83mjim11s/p02oWw/nEI074zdkXI1uPX15Owp5mtpNQjGSYT8vwG0d6IoZEPl
	 49xYvvjS/zqISFjaWMwMsXp1NthAzHmDBwippTsJaB0YZZY2xb2TxrWUeN6UDX8kU8
	 yPyca1duWo1Yg==
Message-ID: <sashiko-outbox-290267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/25] crypto: sa2ul - zero out security context on
 free
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-6-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-6-851e10a43d67@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:05:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: sa2ul: missing Fixes trailer for uncleared security
  context free
--

commit 9a8011dfaa3292ab041dbfe30d4a916d9af6dc2b
Author: Manorit Chawdhry <m-chawdhry@ti.com>

> crypto: sa2ul - zero out security context on free
>
> Zero out the security context memory before freeing to prevent
> potential information leakage of cryptographic keys and state.
>
> Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>

[Severity: Low]
This looks like a bug fix for uncleared security context memory freed in
sa_free_ctx_info().  Should this include:

  Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D6
