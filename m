Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115171;
	b=nvP1zOp9WP7Uc42IVZoy607SMkHwrFplKV/oStF29CwLB9+Ua8cgQEeKyrqfudqU9X4G
	 E35Qh8+vdNti1TMZtcFMf/9IehnndZ1g3QlK43jW63wuarrWe2IBkiAqpVJ6uNorckLfr
	 cCfecKnhx4Yu9lXbg+eVd1f/QaGCGCaHhIa5OtDc+Z7Jph28gJUIDgMeoZTcp01AWYw83
	 AVDBbE7bLdsskOR/E7LixUl0r/mO0O1A/GO7WGsEiqAL/vQnmI4BB3paZqV6GAEdr0yJd
	 OEOoEG6YmIWaJdufKBmHcZBmas0kzCoU+jdHtxtbKM/hCuHNXQ2IM5zHA370Hzm3SMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o+boRLYKOu/E1vPqoymMSkciuRm26HnHhE7Po3K4kbs=;
	b=mkUDPNWdrDjLkrAnLDPaw00U0gOL1MrkPZbrGWoHdhAt4dX28F1DyU3ER7DT1rHy+MNo
	 g/40DFIjDoSuYHzGOPjbdJnt2XLJtq4DXsLYV+iMZAUxGJBCM29IJNkM1ODcWMlC+B5IX
	 SUPXVonTkWjlWYNSFJCn4H86xZK3n2QQEmM3gsEgZsDzM+puT42v8m9g6Ihavwv+8HYDP
	 5cBl46qeiKV0Iomz8JKv0QdlhDP7eQd/0QMQc7Hjtoqg3Sp4ymJXLeIyaXyFg20bHwI2Z
	 /TboRT9EKx5pkxv8ZJdikAPehT3r5VZS5RluJpns2NR2OdwkDMO0/7kriTVL5/LF3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcz3+9Fu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AD14D606A31A;
	Sat, 12 Dec 2026 22:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcz3+9Fu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id ACCE31F00936;
	Sat, 12 Dec 2026 22:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115171;
	bh=o+boRLYKOu/E1vPqoymMSkciuRm26HnHhE7Po3K4kbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fcz3+9Fuu1LbPcXIxfg4B+yKwH6SBLHystE+lxo/8thh+jON4KqAr9JJ9b3/xV5FU
	 NDeEFbtZtx17Em4yilbRndY5KfRLVJre8i307WKzUKMY+cDofliE/vL5VfRpkdJnTt
	 nxu4HhmgNGTa9wjOpLLVwTBfO2n2IvjlFOKc2z+nfx5Ni1F0vbFiBD98g9hAaJdP7W
	 ynY8OUEyj+1/SStbaOhMHgN1gLy4GTF2QPxOjyuyknB5dL0ng2Teijr8x9jiQVYyau
	 jAaT+yag/zBW1smsjTQNKmUV0DQDSWlJ6lFBNtXwyPx7PMAcoNzfmuttAGVo2plAiS
	 EkuWC8r2aeG1w==
Date: Sun, 13 Dec 2026 00:36:45 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH v2] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <ax3MfYmXLnaEORpU@kernel.org>
References: <20261212212049.3904104-1-jarkko@kernel.org>
 <20261212215219.GA114276@quark>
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
In-Reply-To: <20261212215219.GA114276@quark>

On Sat, Dec 12, 2026 at 01:52:19PM -0800, Eric Biggers wrote:
> On Sat, Dec 12, 2026 at 11:20:48PM +0200, Jarkko Sakkinen wrote:
> > For the sake of reduced attack surface, make CONFIG_ASYMMETRIC_KEY depend
> > on opt-in CONFIG_ASYMMETRIC_KEY_PKEY, which exposes the public key
> > operations for the asymmetric keys.
> > 
> > Updates on affected subsystems:
> > 
> > 1. Turris Omnia and MOX drivers depend now on CONFIG_KEY_PKEY, which
> >    exposes only the public key operations.
> > 2. PKCS#8 private key parser depends on CONFIG_ASYMMETRIC_KEY_PKEY, which
> >    selects CONFIG_KEY_PKEY.
> 
> Thanks.  The commit message still doesn't quite match the patch:
> 
> - The option is CONFIG_ASYMMETRIC_KEY_TYPE, not CONFIG_ASYMMETRIC_KEY.
> 
> - The dependency is the other way around: CONFIG_ASYMMETRIC_KEY_PKEY
>   depends on CONFIG_ASYMMETRIC_KEY_TYPE.
> 
> - CONFIG_KEY_PKEY doesn't exist; the new option is CONFIG_KEYCTL_PKEY.
> 
> - The Turris drivers don't depend on CONFIG_KEYCTL_PKEY.  Rather,
>   TURRIS_SIGNING_KEY selects it and no longer depends on
>   CONFIG_ASYMMETRIC_KEY_TYPE.
> 
> It would also be worthwhile to state explicitly that this is useful
> because many kernels need in-kernel signature verification functionality
> but do not need the unprivileged KEYCTL_PKEY_* UAPIs.

s/many/most/ ?

Br, Jarkko
