Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991506;
	b=Dp6YaybQ5f+bR2s+l9pwxrCdlqntoTfNp6PEo2NVIJ5q0SgB0ZlLRnOKv3l7lMdhIBTI
	 FCnOZOK7H6edXCNUCO8FFK8lXmRqpzhMu+x+9IB4rCfs67oJ8RFsitvFVDT2bCSbaZ1VI
	 55zos8MoMtfQAR8h/SgoUTa8Vvb2EwNLOXTXHwStG3EMpPau7q6yzNJbFN2WFcJg3lf99
	 kNYVXlZYtVauIorJ1gaJ67X6ONBSoTqAX0b+LBjSdPD9lo08yyCC+Asd9lQ3+fMCIKq3Z
	 MFS8KnjhbqtjnMNkcswX2X5oqaGBEkCWxJJmydNUXCl7K6kve1cI/B5E50DuhNUYHVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991506;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=K/DzyKQuYvQY6N6PHyUutUUJaBli2MGwrkU+dCq8qkM=;
	b=JTVuFXbN2caw/qeNOfThoZQSNOyqXEcNUF2JNI+/NF538vSgR2x1+Xwnc1jEIdAjeV50
	 ZSp+302L/6TcTPg/SnzeHdcXZ5SFbZnVtf61szzWM81SOnBL/VMMNzPV067jiIz6+qg/M
	 mSS9nBOyl9b4/HLaLYhaYCGSlnKznWq3rmlG9ONUAiHgavc+ir0RJvmZcqNzAcwe6kwCM
	 qu0Ezs8+uaUElEFXdNc+h/p7CDN8botzbqarJRjbK5AXBw/KxBLHeaBxDbK44ufNl2QnZ
	 AtNqOmghPpMHMaugaKhUWeg4Yvo3IoDH1w4eeQXGhja1X7kIce7KOP3vxH8VmSJqzhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=QohL5O2v;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34197606A335;
	Fri, 11 Dec 2026 12:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34197606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=QohL5O2v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=K/DzyKQuYvQY6N6PHyUutUUJaBli2MGwrkU+dCq8qkM=; 
	b=QohL5O2vJXXd7VKQvX/h65FsIqGpTzr3gJ6HEf6x6dNyULK4GY0GT6CwA9bTYxYo0Uoy6ZxYOOd
	+P0zEs/TPMfhTuEvMYtFAnZI7Qt1YShC3N7mkGZR/T6lIdVtqNeLxOsWBfFFsqJZ7boT8P64HFVy3
	iThLFQV6OHjmKUyd/2kA7Gbr/mJUPRsHnFn/5o/KznMXOtOqXZWXJrc07cBM5vl1KRCZNutDwyiOB
	iODx4CZ+QnVmodE3jdR0BerFHKfhRg0M1MY5dl4UUAIMAB64Zh2WvZJ4E3CpSDML09umm5mgYCaMH
	YVfSqz0tSnNnw0BMML64v8lLc/wuIrGOBJGA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzZo-000000082l7-37j1;
	Fri, 11 Dec 2026 20:18:17 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:18:16 +0800
Date: Fri, 11 Dec 2026 20:18:16 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: florian.bauckholt@cispa.de
Cc: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>,
	Stefan Berger <stefanb@linux.ibm.com>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, keyrings@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: ecdsa - Reject non-DER X9.62 signatures
Message-ID: <axvqCDTDSJ-xoOMd@gondor.apana.org.au>
References: <20261201-ecdsa-x962-der-v2-1-00ba1a98a530@cispa.de>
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
In-Reply-To: <20261201-ecdsa-x962-der-v2-1-00ba1a98a530@cispa.de>

On Tue, Dec 01, 2026 at 12:21:36PM +0100, Florian Bauckholt via B4 Relay wrote:
> From: Florian Bauckholt <florian.bauckholt@cispa.de>
> 
> The x962(ecdsa-nist-*) template decodes Ecdsa-Sig-Value with the
> generic BER decoder, and ecdsa_get_signature_rs() only strips one
> leading zero byte without looking at the INTEGER's sign or encoding.
> As a result the following encodings of a valid signature are accepted
> as well:
> 
>  - a SEQUENCE tag without the constructed bit (0x10 instead of 0x30),
>    as the decoder ignores that bit when matching a constructed tag
>  - non-minimal length encodings of the SEQUENCE, r or s (long form
>    where the short form fits, or padded with zero bytes)
>  - indefinite length for the SEQUENCE
>  - data following the SEQUENCE (the decoder does not check that the
>    whole buffer was consumed)
>  - r or s with the most significant bit set but without the leading
>    zero byte, i.e. a negative INTEGER read as positive
>  - r or s with a superfluous leading zero byte
> 
> RFC 3279 section 2.2.3 and SEC 1 section C.5 require Ecdsa-Sig-Value to
> be DER-encoded, so all of these are invalid and should be rejected.
> 
> This is a potential but unlikely behaviour change for users of the x962
> template (X.509 certificates, module and IMA signatures,
> KEYCTL_PKEY_VERIFY): signatures that are valid ECDSA signatures but are
> not DER-encoded used to verify and are now rejected with -EINVAL. The
> p1363 template is not affected.
> 
> Rejecting trailing data relies on KEYCTL_PKEY_VERIFY passing the
> caller's signature length. Between commit cb481e59ea6c ("KEYS: fix
> overflow in keyctl_pkey_params_get_2()") and commit 94cd21592349 ("KEYS:
> Fix asym key overflow in keyctl_pkey_verify()") it passed max_sig_size
> instead, so trees containing the former need the latter before this
> patch, or every signature shorter than the maximum is rejected.
> 
> Add a test vector for each of these encodings, taken or derived from
> Wycheproof's secp256r1/SHA-256 test vectors.
> 
> Found by differential testing against other ECDSA implementations.
> 
> Fixes: 4e6602916bc6 ("crypto: ecdsa - Add support for ECDSA signature verification")
> Signed-off-by: Florian Bauckholt <florian.bauckholt@cispa.de>
> ---
> Hi,
> 
> I recently tried out differential testing for crypto libraries and ran
> into a DER-vs-BER discrepancy after hooking up Linux's x962
> implementation via UML. I don't see a security impact: the signature
> must still be valid for the key, only its encoding is malleable. But all
> major implementations reject BER encodings for x962.
> 
> The patch works around the fact that the ASN.1 input is parsed by a
> generic BER parser by checking each potential difference between DER and
> BER. This is the minimal change, but a more generic "strict DER parser"
> might be a better solution imo. Should the ASN.1 decoder instead learn
> an opt-in strict mode?
> 
> The keyctl dependency mentioned in v1 is resolved: commit 94cd21592349
> ("KEYS: Fix asym key overflow in keyctl_pkey_verify()") is in mainline
> now, and v2 is based on it. Without that commit, KEYCTL_PKEY_VERIFY
> passes max_sig_size as the signature length and this patch rejects every
> signature shorter than the maximum (the failure Stefan saw on v1). The
> commit message now says so for backports.
> 
> I did not add Cc: stable since this is a behaviour change. If you would
> like it backported, trees containing cb481e59ea6c need 94cd21592349
> first.
> 
> Tool-generated content: I used LLMs (Claude) to implement and iterate on
> the patch. I'm fairly confident the fix is complete because it passes
> differential testing.
> 
> Thanks!
> ---
> Changes in v2:
> - Rebased onto v7.4-rc5, which contains the keyctl fix 94cd21592349
>   this patch depends on (v1 pointed to my keys series instead)
> - Commit message: "potential but unlikely behaviour change" instead of
>   "behaviour change for every user" (Stefan)
> - Commit message: note the dependency on 94cd21592349 for backports
> - No code changes
> - Link to v1: https://patch.msgid.link/20261112-ecdsa-x962-der-v1-1-36b24c5f5e11@cispa.de
> ---
>  crypto/ecdsa-x962.c |  36 ++++++++++++
>  crypto/testmgr.h    | 161 ++++++++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 197 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
