Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457238;
	b=ODXjDZD4xtDbKIY88PidQMCB1OKi2yFegO7BZ5KvqGnAv5AwtbXRZSZA4dEWrhU/5cuY
	 raL54e4OEHhmmxNDmLZqz1esU8R6EZkYcpknEJwhhWEa8v7kiafs5y3rkH3MjlROzhdHL
	 SfkM0cYaVStkpAfXVhu3o62UN6Gxo8GbrMhq+OLQ5OUrqf/ZZ3G739QL/0TlstbnVO3ZO
	 fYwXmDIsfxhbKIYSE2Hzhve4gA5/fy3UDmov6hXAF8ZHwIXW82fipOchWjxO7+0dHO++s
	 szvvMn2EWTqlLxFt0ZUmSM48G/NcmTIqEsUC6VkqjLl/z8TWenlUNiOqKTGRArs/qpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7pWv53ZId/g/+gTHterL5KhrsTLDC0UMhO/GSb4Mqk8=;
	b=VpUMiaDcD0tR3Xexjho8rKcazXgdOPOQ8a/0qo5Kr0AeNXTsqd0llVSh/dghVWf04EsH
	 ER6EREmgeSGTj/Rhq61/D9WVEQe6+MwYCwu5A2SI6/Ntn9RC4yycOMHLXLbMSjjwb6UP/
	 pUlaWB6Xzq6CAQK23LKi6bkdrzIFO0UkTgsH8ImigNRLKNAhFiy6fOKP9NVg2QtXoMdbV
	 GMArQXoPCxnBCzxrWX00mlIlqkg5zha3nxxPKDHI7cnv+ZFSHjXgqkRzdKc6YoXNCJEr0
	 FJ/E/x0bJuyyEldvPngSNK7b8EdBOA4s7p7ZZIFwj8hoFff0aoRpUaRuFR+5/HZXCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO2wkmH6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0551606A690;
	Wed, 16 Dec 2026 21:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO2wkmH6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85A551F01562;
	Wed, 16 Dec 2026 21:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457237;
	bh=7pWv53ZId/g/+gTHterL5KhrsTLDC0UMhO/GSb4Mqk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YO2wkmH6WenKUwrnuupKRb/Jtjl8xi0ZnCcSfAxkfEMdunU7P6uSckV7AelE8eZkN
	 LpaPwod2mTdw6AbsV1qsEFGabcOjo4YlUA/zZRvOatAVBpA/tHbyRss7GPTqaAmEdg
	 W6OK891Bhg2Uv1QgEGZ3JYyhMM5oNAcbpTSdRPMG76a8+yG/FZEmiGUx/teVERh52O
	 4kauJKwnRfR6twtujrXosz3eDbzqEj+VZsz/jvm7lKEKLsiVRRih0rvOEeR8Gc1tvo
	 Vu/xQqEnFO/4s0kEvzs1n5s9XbWVfLxjvt+9NiK9ZqHuy5m9V75UyvRDyGlmTgiIfQ
	 HHYj6RvquZO9w==
Message-ID: <sashiko-outbox-273978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/37] tpm2-sessions: Reject mismatched response
 session attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 A. Donenfeld" <Jason@zx2c4.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Peter
 Huewe" <peterhuewe@gmx.de>, "Randy Dunlap" <rdunlap@infradead.org>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "sigma star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit
 Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261216210111.2704474-16-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-16-jarkko@kernel.org>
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
Date: Wed, 16 Dec 2026 21:40:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: missing Fixes trailer for commit 1085b8276bb4
--

commit 78b8fb361d46f5a9328da001869d1f749f223dba
Author: Jarkko Sakkinen <jarkko@kernel.org>

> tpm2-sessions: Reject mismatched response session attributes
>
> The response HMAC uses the command's session attributes without checking
> the byte returned by the TPM. Reject mismatched attributes before computi=
ng
> the HMAC.
>
> Link: https://lore.kernel.org/r/32a8d3f585f08d3f19a591c456fc6cf597627dd8.=
camel@HansenPartnership.com
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
This fixes a missing check in tpm_buf_check_hmac_response() introduced
when the session HMAC API was added.  Should this include:

  Fixes: 1085b8276bb4 ("tpm: Add the rest of the session HMAC API")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210111.2704=
474-1-jarkko@kernel.org?part=3D15
