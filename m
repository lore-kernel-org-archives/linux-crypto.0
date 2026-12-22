Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961650;
	b=CrCOT7PTaVgqToRCwDBrR5jt9YGhdxgqMYdjH10lyyGl/vC1I5sKXVEZwslzngtUHMlw
	 gqLxhyBlAkZiNBv+MdCY5E6wH9IGKBDSLMh3y8ckf6bRUSxr2oa1VBvrMPjt15HwQRnr9
	 KWyOWGzwzwDP4mGaEfZthjIjW35a3cP52YmJq4W1x/Tawo/7tg6xLYPxsZJpFABPOjjPN
	 2zsgOWu01c1jNvQ24cNcHsOqelrRztuXYXI4aiV0J+8V0DPkCEztKhYtCzq5OUdBduE42
	 gMS60vYl/70P+dH66V73OON82k8e5HqBLIw5rmldjshRaJyJJl8rSoKdHrptNSMTxKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961650;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1o1kgaxiEUtSRlWSEQXjsZGDpx0jDbkmkzf+CxTi2sg=;
	b=g5LLBAsc7AA/9CwI6A9WMp8gtshKPmGTkF5oNqtawx2v9Q8ML6uAxqs3nskXh80I3Hc8
	 NW3JGTcy7TD6A0264D6oBGQHeluaiHqSWQv/iZuQwsKiOSb9So75sDQJnzgseJx9QA60r
	 NcIut11s3QsAZCQ8aFauxS6Ov0y6zhXW7u7YjQfOSNqaXSEm3pYCZd8hNjNvjDcw8ELvP
	 fbk68toewT/QiZrP6PRS8n4/4rRnfYP3DQxlFUtWtpTXOJc5wWNUuLQbxQnSxNxl47bOx
	 jK3p1vZecbvDboaXCF8h+a3yEwwYiGCp08U8nzQndPsfWplKQAjpt9s8390jEaW7S+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qep6OQ/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6871D606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 17:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qep6OQ/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2611A1F000D9;
	Tue, 22 Dec 2026 17:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797961650;
	bh=1o1kgaxiEUtSRlWSEQXjsZGDpx0jDbkmkzf+CxTi2sg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qep6OQ/XBtgt7eBaftUeJT54pnSWN336JjmLA2oPsyX/zGA0mkHVMEVAym4pwTuTl
	 msMwa7L5dJLgCMkEv8e/fpcPpZdk6+okYH+BX+tJ8mSXSkXiSK7+SR/T4aV3XO0r3h
	 ZB2F8PjT9v0pzR5ST3v4DE1/kCgP3+rl+2ccQSJsgXe9qrBXmkGue9jHjP6s9gv+KN
	 KGB9RI2Nyt2aYqBfjqHH4UvrdXgChnGR/TGDpXmUf4+csFQrKKcdCxTPMawVC0ka+m
	 MhBgv6cNP1G7BwTC4269/55Q5jh84SlpGYQrBtONmeJ8UWEr7e1z+CCKpSy4wNdGOw
	 CiGd0bfeTdrsA==
Date: Tue, 22 Dec 2026 17:47:28 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Torsten Schmitz <git@torsten.dev>
Cc: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH] crypto: af_alg - allow gcm(aes) for priviledged processes
Message-ID: <20261222174728.GA817903@google.com>
References: <2a839e6e-b398-4a48-bb5d-43961a73de65@torsten.dev>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2a839e6e-b398-4a48-bb5d-43961a73de65@torsten.dev>

On Tue, Dec 22, 2026 at 03:36:43PM +0100, Torsten Schmitz wrote:
> This patch was suggested by user loqs on the archlinux forum, after I
> reported not being able to connect to an EAP-TLS network with iwd.
> 
> I have confirmed that this patch lets me connect to an EAP-TLS wifi with iwd.
> 
> Other users of ell may also make use of this, but all
> reverse-depends of ell I found have CAP_NET_ADMIN too.
> ---- 8< ----
> iwd uses aead gcm(aes) for EAP-TLS.
> 
> Commit 2f204fe718f5bf5 "crypto: af_alg - Add af_alg_restrict sysctl, defaulting to 1"
> restricted the AF_ALG interface but intended for common uses cases such
> as iwd to continue working.
> However iwd's use of gcm(aes) for TLS was missed.
> 
> Suggested-by: loqs "https://bbs.archlinux.org/profile.php?id=80022"
> fixes: 2f204fe718f5bf519013cc2536ad7bb2cbb51661
> Signed-off-by: Torsten Schmitz <git@torsten.dev>

A fix for this was just merged for v7.5-rc1, see
https://git.kernel.org/linus/5e45c3caf22d0799

It has 'Cc: stable@vger.kernel.org', so it will get backported to 7.4 shortly.

- Eric
