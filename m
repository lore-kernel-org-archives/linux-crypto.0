Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889125;
	b=HoMbjaOIQEKcQ09qowK8iEvttOa11EPHlWI45E5vbIvaKbOamqYs5KBbCXhFMqxfEnyV
	 36Nvsi1sPbte4Dv8Vgoi/i+y+qG5XH1Bibz9dBmU8bhOLkATKHRi+xqOPsXKu2FkS3/CI
	 AaBzOrSX4Lyb/CKlF8qrf7E/ClM3Xn0aH/LlPNGrD4UPTaQhyTpnSAyKaKOMHPlIVMib1
	 FnMnfIzp+UOBIY8y49EAol2h0fNdCUIjR1oDEzgvX1ylmYkoJcK9EkpSPPyyK1PWrRIlj
	 a8NvPbirDcl2prHC/maZ1XZ2sNQxgJLqyPulEaGtldK0jzDJDIdlBT8vRwTsd4tM+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889125;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qNo4e9dVsFAr5lF0mYsUU++/DpMWbBGQt7xs0GEvxIs=;
	b=ZYvXgq+LU3OiCRsbHG8dQr5PjfFuMhu4N5UP7/cA/XYPzhf7b1/1FZzx5lwE2AmphFGW
	 ympfYqo0vaTkVzi5IHUYUQWaC7UpLksRH85eTnany1sYNKgA/1w4YMUD/zahYrDEjk867
	 ub+PCVfhq4rtkQfe0qzdEHItLhW9GmmOG5hz15cSNL6mOTWAp1Yog/mJl6yxvfEM1rZMC
	 eKAo78ViroFDi4pS/iuXlR/Jgl/MO31AjxmVaXSDudG34HE54g72I10cau9pIOKRSFcPE
	 8TAoGtK0cteqIxI3jgcypQFlknAjHOVHebfWbMkeiiPip+RnrDanB3XXRhrHsySz1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=T0xrs0VY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ixOfp7Mc;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4985606A31A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 07:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4985606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=T0xrs0VY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ixOfp7Mc
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8FF107A0284
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 02:52:02 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 02:52:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796889120;
	 x=1796975520; bh=qNo4e9dVsFAr5lF0mYsUU++/DpMWbBGQt7xs0GEvxIs=; b=
	T0xrs0VYja1jlrizNyH9ADiLe6PswIiQD1qEZjDilXuYoh+Sga2mVqKaxTINGCRn
	GGf0Bga2jXHpS8t2/g31eXA8NoeagAyDd7WStdLfJiMAP2SRUzMHyOcdXvGegd8k
	uA2aOM0MS/ZPXieqrBRwx/1voftTz5rjAJxeOmo1bsKiPigJCGb79/i+Rb2eUd0h
	9UTgDnlgEiGkAL4iF/so0LhGhzzcIq9caKtOCwO4EQpHPvZL1rPsBwPOsQhyGZMA
	f0fHs4DJS0e7zA1T+yGPxZQEs8srNQcdfly1G26PHTaKEFxBuMi30PupiaEDH0Yf
	u9nhZ7sMlAGTi+P6f9C0XQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796889120; x=
	1796975520; bh=qNo4e9dVsFAr5lF0mYsUU++/DpMWbBGQt7xs0GEvxIs=; b=i
	xOfp7Mcq6y4oEEXulm6giTHt9OYqVZmp94KSMr7a5Py1mkfdGBrgLY3ZMBLnSmoW
	RheH5Hrdg23MszFIEVhyKMtKubIgzZ8jnVPIcj8ZV3ZBWM/EUEeEueieeUEZxdCs
	WmIKAmho0f6BizrAkMtND+RuvMof0ubWpQpUR2GIFI+wjkq8WkgSO5ZraiP0uyv/
	KHJTCyRzZ2DZeQStZZCESuDbKeDv7xI4TS7/5y3mGxnXCiqtFSfHXd1pd6HBU1wC
	XpCLA53e/Fm7du9Ibegrx3xPVH+qXUal+I2AbBEykWIH9oI0AxCVQQbl8FYTNZXt
	S5ATxLh0tSXjD8hY5hNUA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796889120; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWNyeXB0b0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:DRiQd3I+JK/dUQRpWaLdrjRtdIRnok+uAZ9v3u779ygrl/U
	arHydORhb5W6cX6JtiP4QMxST+HKQDpdikltOSmzM0K89qCu8vcNJwAWO7FL3Ypg
	/uT4pgd2BRpSutWkuMjDV5TIcHQl4+oYEs6s9wSfpjn+bjsB55uMCXnhaSwj4AmA
	8GTlDfVclRwlfeWvoMCZqNsIKpb/PaxAVs2fcbLmqOYXfTaIPxUJiOXk3dILJxT9
	CvbS839lZBgs6ARXstVojS8aNEwTwN3UGYChCXwiJ/MA9ZYSvHjZT0gcKquw5f6C
	m02cn0ExEl5V8jOxG7OQq1bLq+HJ+0uNuVBJ3ng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2Vjoljxye4bC5frCvrjkOGL00y/LPa11rPqu/lJPlCA=:faVLUkB9zkuzO5ePQz76RDs9Lj/PQ1aG1L5spYHj6bw=;
X-ME-Sender: <xms:Hloaa8cPnDZum5z1PFo0CUemQMhC28lmA3Nk6PMmQjRvCrHSllWEQQ>
    <xme:Hloaa5BVom9imo4Jqlaoippj7HmDg4rLzJG3enAZuEaCdouqH6BN8FPpmKvMn_vC0
    cwKCnRCNC1dfpdXj1ax7yEztd7mmRF2NcDvytApZibyf6ctcRmC5dm3>
X-ME-Proxy-Cause: dmFkZTFZeYHui5qXuduSRX5zJGqGFHGVNfNk9RL8+oVgpoQoLnchwRgQVEKWHFkI5Md7W9
    IZzJabw9sbMw1TrRUCFG/se1+c5NYI66zcjpcvTxZCqKbMAKJCzV50zGaW1CkJ71XCycwC
    kWhII7KwSAGamLl/Cl7OP3iQtv/42/0XdGQiPd3kam6kh0elkaXAkPZcALxLgyET+pCJNu
    /M22FiltshJ9gzGLICP+asAFKEYsSU3GxnyxHaT/iFWSGtnfGaR1PRZ6T63ebLGZMdQaWx
    zLsbYtX0AlvNZHm6lbOD1JOj+k13RK7Yex0Ozup4GPElogeePUNHhD9RzO3MiYYT2wKuQV
    QD2JxnJMJR7Jw7v4txdaOVBE7M1x9y+ZwVQcD01H4ASgUxRt42k1YNds3t9C8H5cIZgVA2
    HB4MHxrSwDYbGlYC7YPqLfDeVSITDcUbrl7ghYNUuUtBny8ETXUjrxZveKyXHkDUU5xd1Y
    comqPzmmff46+ISCJ1liXJnuxrejtQwjB3/PIZPx8YoRnHY5RArdif5hU3SI5e/nEPsvD1
    eIw506S7Z1bH7VP6RWI6XLuwFzLaBiJ8Ch8nLqTvn/UhqsKyMNFQpzhgE2qH5jRXMr5nAA
    basUAFJ2yhJC4QWlMMTJ99HdDUq0ktLWc7Zb0LZZUICoCfKzIceYyXB997Qw
X-ME-Proxy: <xmx:H1oaayDdRiCXJ0wPb8SAsdk1YDtgmIf_xZmfjyp9rdrm0G2LiFaMCA>
    <xmx:H1oaa-zqJAFWxkxB_QfJjtAo-3fl_JxsO7tOjKTmhzY4wzbqnaz2WA>
    <xmx:H1oaa33qm8xgTEqbvwxSDluUD-vV_-PTMx-R-uaK-6q3cs-NhF7ekg>
    <xmx:H1oaa2yT-lKPu7ZWgIhqtnA3EsoOQVU6GgRgQkmj3BdLa-XanP0nZA>
    <xmx:IFoaa-83fnLfhNusxDHSI--Khj92VRUYIw_9oEUO3xehXCiLO44dk5XU>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 31F5132A009E; Thu, 10 Dec 2026 02:51:58 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A3yZ6qw-Uj4g
Date: Thu, 10 Dec 2026 08:51:26 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Eric Biggers" <ebiggers@kernel.org>,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, "Theodore Ts'o" <tytso@mit.edu>,
 linux-kernel@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, stable@vger.kernel.org
Message-Id: <46434f47-dcf9-4a14-bb30-2bb16c750f91@app.fastmail.com>
In-Reply-To: <20261210074423.48917-1-ebiggers@kernel.org>
References: <20261210074423.48917-1-ebiggers@kernel.org>
Subject: Re: [PATCH] random: fix cpumask buffer overflow in try_to_generate_entropy()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 08:44, Eric Biggers wrote:
> In try_to_generate_entropy(), timer_cpus is allocated with
> alloc_cpumask_var().  When CONFIG_CPUMASK_OFFSTACK is enabled, this
> allocates cpumask_size() bytes.  If NR_CPUS > 4 * BITS_PER_LONG, that
> is based on nr_cpu_ids rather than NR_CPUS, so it is smaller than
> sizeof(struct cpumask) whenever
> BITS_TO_LONGS(nr_cpu_ids) < BITS_TO_LONGS(NR_CPUS).
>
> If no housekeeping timer CPUs are online, the fallback path does
> '*timer_cpus = *cpu_online_mask', which copies sizeof(struct cpumask)
> bytes and overflows the heap buffer.
>
> (This is reachable only with nohz_full= or isolcpus=nohz, since
> otherwise all online CPUs are housekeeping timer CPUs.  Even then, the
> kernel normally keeps at least one housekeeping CPU online, so in
> practice this is only reachable in edge cases where all online CPUs are
> excluded from timer housekeeping while the CRNG is still uninitialized.)
>
> Use cpumask_copy() instead.
>
> Fixes: 5d49f1a5bd35 ("random: use offstack cpumask when necessary")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

Thanks for the fix!

Acked-by: Arnd Bergmann <arnd@arndb.de>
