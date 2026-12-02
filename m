Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178086;
	b=AzTMjLRyIZWSFSjwtohbWzygudSd/nH/cCnIaYdLGdA032Z5BPhzeC9l+wNX1S4fWD+c
	 yl+fHg75Me1tLbJxvV2U1aWryc0OYRXl+o4pAQQGFeRpkqMzUuPXaTztUT20+gk3zKowO
	 pmdid45Wjsoje0F/pmHv48JOzF6BubqlUbbkxCwaf0kxf93Wx4r71hbBpwKHJQ0HIQmHd
	 NXdszuOcQj6IQqqmCbbTPWeL1qgQg4bXz2ppvQ627tjeIH2ulj2lHSvMEr9clUFsZRkh+
	 BVbzKRpn0Iqz1t7FuQrEahR60W1+12LCnQJVb/c7o7JU7aOuRzGhkMYZB0UbSOvCPTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178086;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kp0t7e7aOeIltSnwGZ9Bkdl9lydRWZQvUVrjL1BV9Ik=;
	b=4CRcRl6JjX8/Rf5v8FJsDNOmM3agAIIsYHRSQBKhgyUNYoRfmT8hzGeBm/k2/vSFcfbx
	 fgYjbyYoOGh/FX11cWICxEFc5nMRaNDoGwIOipzitNMYOkZ8uNSusWDCJFbRXvYuDrdeJ
	 zemoEJWdb3SVhdN+kRwfhFow/0yO5LMgEcNI3VDr0UOEoQ4Ey6K1iGxm+0xp/aP82wRoJ
	 h71DyPUBYB6p7J3zKccNOvihtw8SWzZQulnOjri/3p/B9qKIKlDtELi9AZ5ZHQCDEJ8OX
	 IX/XNhIza8SK47Ic7NMzaWGP77YafpIu0k4T2e+8BDSpB/a3ltWIn5q3MX/bRjoYr6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGfVPBhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF61606A68F;
	Wed,  2 Dec 2026 02:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGfVPBhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D03B61F0089F;
	Wed,  2 Dec 2026 02:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178086;
	bh=kp0t7e7aOeIltSnwGZ9Bkdl9lydRWZQvUVrjL1BV9Ik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lGfVPBhnYt7jXRwKDauxklQQwP3LG5K7bu67ohOoXDoCeOocAyCQqZ9t1ZFihhI/m
	 T49kUpN/EGTyJRCMzC5lvwWFo07L+h8SG8n011IGKPV2Xh5njVsW5fLEPvEh3rMNSV
	 eFrDgsVVyGb8pp+CYaxRhvjJmZOtONHszx25h5Buj4mJQl7wRXormJT7amFS9F8AAD
	 EgnRW0HzAkQwY70mmhNF9NCerUdF3W0w4uQJQJ4UNdX1P8AajQp7MS7dVvUETElEKb
	 PR9FRRbtEj/R2G5Ghb0GHB2q4k85wdL54AmtSunkWOGRFd6IqmsnScAl5Nn4h8eciI
	 CHTtuACpC4qbg==
Date: Wed, 2 Dec 2026 02:21:24 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] crypto: testmgr - Add Adiantum vectors with a
 partial last ChaCha block
Message-ID: <20261202022124.GB2427638@google.com>
References: <20261201080825.56171-1-laveeshb@laveeshbansal.com>
 <20261201080825.56171-2-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261201080825.56171-2-laveeshb@laveeshbansal.com>

On Tue, Dec 01, 2026 at 12:08:24AM -0800, Laveesh Bansal wrote:
> None of the existing adiantum vectors has full ChaCha blocks
> followed by a partial one. testmgr does not have any other
> implementation to compare adiantum against.
> 
> Add new 145 and 1041-byte vectors. These end in a 1-byte partial
> block after full blocks.

Maybe go with 175 instead of 145, so that more than one partial block
length gets tested?

> diff --git a/crypto/testmgr.h b/crypto/testmgr.h
> index 14b0e1181b7b3..8635a388eb679 100644
> --- a/crypto/testmgr.h
> +++ b/crypto/testmgr.h
> @@ -31786,6 +31786,328 @@ static const struct cipher_testvec adiantum_xchacha12_aes_tv_template[] = {
>  			  "\x60\x1f\x88\xae\xbf\x14\x2d\x05"
>  			  "\x4c\x60\x85\x8a\x45\xac\x0f\xc2",
>  		.len	= 4096,
> +	}, {
> +		.key	= "\x13\x40\x42\xb6\xab\xb3\x70\x17"
> +			  "\x03\xcf\x23\x3d\x9a\xb8\xed\x7b"
> +			  "\xd6\xcd\x7d\x9a\x32\x01\xdd\x57"
> +			  "\x0c\x10\x04\xff\x50\x7e\x78\x73",
> +		.klen	= 32,

Can we keep these sorted by increasing length?

- Eric
