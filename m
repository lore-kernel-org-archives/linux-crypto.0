Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469504;
	b=sTykoU5kx+BAUaw8+mVndTlGg0OYW7XlvebXAzDRShN20DcA6Zf6ac92+WIoXzSA36mE
	 xY8d3nMyFSIjYpekNm573Ox5b3GYpLsxBXOsLijveZXj96GnaWtZdlctKu4MCLqihTH/i
	 y8K1esYli3+qvDCauCUrJSWG/S+bbb8lincPxoy7jFtE5+sOlnSJgC9aynniHcs6icgoC
	 MCwodHvyXinYCnJTCg2aORaI18Wk8haLNmQhtvrn5Mb7D+4faclJL82oIkwqqtM6A6ZYW
	 TknNAnsiQsPnCt8ewPjSOWJqTPwLQDHgkUNpmfZB6Ta5atQEy7lUWNYhftOWkDPaElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469504;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aKplhHbRuEkV6wUTMpVl8YbuVsphxt2raNH51L2kraw=;
	b=doPI4JzuFYKFnnSZ+9nCNqAB1chrL84A6zACU7m814vNeWoqJDdR/AO2g2Uz3cTv1o/L
	 oEx+bRIqRWy1IFX10gD2pEltDElRY52y6YsgyfTMNT2+l57Ct6LQ2M5puoskUolp0fYvn
	 5Rv/wnsuyG9/CvzakDyRF3A6CzHMi9ajr6Zf/lxiXRJwGYAZKNbsYrax0v/N0LLstXtQF
	 AYYTLsxyDY3QUVFj81/9+D/XFBpj6sRh8JHLFJdSAnVXjb+Vt7h2LOBssf9AFPFqOHkXx
	 RxhwSG5LQ3QOOtbcWUBrBl2GccM/3VY1/RDQcHPbckA2BSTpA/WVM22GqSVspdjpRbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7P9l9GL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2BD3D606A31D;
	Thu, 17 Dec 2026 01:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7P9l9GL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1AD1A1F00936;
	Thu, 17 Dec 2026 01:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469503;
	bh=aKplhHbRuEkV6wUTMpVl8YbuVsphxt2raNH51L2kraw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I7P9l9GLJoz/q3gET5JrsDrfmcAS0Hzdv2sQWeNhUu9Y6wXEBgprFOmTU0HBhI1OB
	 rXutNdsGRaM5zGLXI6BX7X6NyyOaK5pzC00a8j2M3tWszFcFAxut8TapwBCIKNq4xp
	 nWvT3rPJCeKvEn7FNB2O+p6nimgVDMCOyP+pK2/iG7+4X2c8XMGC3r4CAFyB47MtMa
	 HFbVzVo4U4QT4DDmF97zXL6/dCHiw5+uQ1l86ikjF+rltudq9+ANtucOnCiih5N+f+
	 C4O2Wenv1pEwxM9ufSBngRX6Xz4+YjIEsPYYdXQLOFpyHxJyg2+Z0dWk3VPR633kgZ
	 hWr0pHC8cOgVA==
Date: Thu, 17 Dec 2026 03:05:00 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: keyrings@vger.kernel.org, Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v4 37/37] selftests: trusted-keys: Exercise TPMKey
 policies and key recovery
Message-ID: <ayM1PIftC5UehwQb@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
 <20261217000802.3450604-38-jarkko@kernel.org>
 <sashiko-outbox-274265@kernel.org>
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
In-Reply-To: <sashiko-outbox-274265@kernel.org>

On Thu, Dec 17, 2026 at 12:34:24AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] selftests/trusted-keys: HAVE_OPENSSL3 probe omits link check
>   against libcrypto
> - [Medium] selftests: trusted-keys: dm_crypt fixture pins trusted.ko
>   before lifecycle
> - [Low] selftests/trusted-keys: config enables DM_CRYPT without
>   CONFIG_MD
> - [Low] selftests: trusted-keys: recover_key() fails on preloaded
>   non-TPM source
> - [Low] selftests: trusted-keys: hardcoded tpm0 paths break after
>   rebind_tpm()

This is good stuff because it is shows that emulating also application
alike semantics with recovery etc. gets Sashiko hits. I.e., I consider
these Sashiko comments in that sense as plusses for the QA side of this
patch set.

No rush to fix them.

Br, Jarkko
