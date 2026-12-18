Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596848;
	b=krstkLoVucZp9xFLsWvPTyBXQsiJrj6RrZfnLt1SNn+BxfZo5Km7t9AjkApGOHCxWUfV
	 avHVlG+GDvgl8JHwVuDVwrs1l3N2sjBqzZR0BYfRlkhqNiuQLZhN3zFXnUA/iEO7QP6bx
	 h/ahID2nxY2xD56VFZqzvSpU8Tey0/Kjl+sDky24nTxzpZYG2JIbN7AU4f3c1rl3ocUid
	 2bARKeKUCN41SPeRnfejezBJ5dSSEwaK6RT+6sciXBBZncV/OGn47V2IBb2nXgwmpS24h
	 JY89yXi+PYhe6dNYgtTOjZxA1ev/5KncngFtl7Rx9hkIPLrqACHqXjvc+WvTjDCJhnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596848;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3UAULKG7GKep2HqgRg2EdVUReHUuVNXjUbBmuQcYb4I=;
	b=vu2r6jqoLngxfq10NsKoSZw4Bp5oIRvCZ/A+hakjNoOgLibm1YxR+yr/n4j30f14WEU4
	 78v+o2eohEZTCxt+WDBiEapdfoinkgeK+qautz/cD8K0HtIMf4CD2WjJc2F6jghO6Nn3q
	 B8HlGUcOsFOkpKaON+BYaha4X00/xb3inubDr9+xL6dSIVBLlxz5f26XClRN/nNk1sGUp
	 IECtcOn0tA8pMx0YTmsnjWV299UHCG/N9iGf8hls6qDKZsPM4Uu3PoAnoyfokI/MhRGLr
	 +MEhysoucLCun1PGV2iomBJthg2BY20pTlKIeKeJAIIna2JBE1AS+vBVOK4y9i1Wi0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZRrqpLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 64BC4606A687;
	Fri, 18 Dec 2026 12:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZRrqpLH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4BD291F000D9;
	Fri, 18 Dec 2026 12:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596848;
	bh=3UAULKG7GKep2HqgRg2EdVUReHUuVNXjUbBmuQcYb4I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LZRrqpLHV/cVHVEbGWhfOMceS+m+VIfly+5w25rHbFjJoZudBIJ+sRZDc199yqdiX
	 3hRF6wjOwjwZtfRjfRrpZIaVyBcU77VzQZ49r713IFUU2Cw9Cu9wC7NDmBdLSByc76
	 fzuixYVPDzy/E1OsP+f73YFhUvu4Aim/3dBBa/cdvJKsauY8sStTWSFjxMVZ9RKM2u
	 YrmFEt82OpvWjp02PblWfSuJGv/4rP++B4+xpbHwrqtvpogntsCRaBSF9glT+TxPwQ
	 aqk6qcUrIGoVPJAtdn/fC7YaOUU4rPRs4yiqi/iFYwyz+RCQhF5Ou26m7cBBoh7E4p
	 coK/7mFhLgihQ==
Date: Fri, 18 Dec 2026 14:27:24 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jonathan McDowell <noodles@earth.li>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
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
	Kees Cook <kees@kernel.org>, Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: Re: [PATCH v5 17/38] tcg: Move algorithm identifiers to linux/tcg.h
Message-ID: <ayUmrOG8M8u_FLwf@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-18-jarkko@kernel.org>
 <ayUfpiqQm16wyVbC@earth.li>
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
In-Reply-To: <ayUfpiqQm16wyVbC@earth.li>

On Fri, Dec 18, 2026 at 11:57:26AM +0000, Jonathan McDowell wrote:
> On Fri, Dec 18, 2026 at 01:50:45AM +0200, Jarkko Sakkinen wrote:
> > From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > 
> > The TCG Algorithm Registry assigns identifiers used by both TPM commands
> > and measured boot. Users of these identifiers should not have to include
> > the TPM command definitions.
> > 
> > Move the assigned values to a standalone header and use the TCG_ALG_
> > prefix from Table 2 of the registry. Keep the TPM-specific error value
> > and PCR bank limit in <linux/tpm_command.h>.
> > 
> > Link: https://www.trustedcomputinggroup.org/resources/documents/tcg-algorithm-registry
> > Link: https://lore.kernel.org/r/20261211203945.GL2497031@ziepe.ca
> > Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> Reviewed-by: Jonathan McDowell <noodles@meta.com>

Thank you. I hoped the review guide would make this in parts more
approachable, and I'm glad that it seems to work.

Mimi, Roberto, I also started my first patchwork trial [1] with
this patch set version:

	https://patchwork.kernel.org/project/keyrings/list/?series=1247312

I could not find this from linux-integrity for some reason (I need
to recheck later).

Not going to heavily use it until I figure how to use it for favor
but let's see how it works for the time being.

Br, Jarkko
