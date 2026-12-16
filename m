Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461689;
	b=MNZAQSIMTdQRpccdxKQnyMyiyxrwspflPLFeU6cD64GtuVn/IdmhdtQYe6TpE97eoDBo
	 L4awRnA8x8lJFpESODA46kMrvc7E4xb0Q8/bEj4eHie/tffIGoLZFOLEZpGzZMVu33n8r
	 7dLyeEzqDBMOS4OOfNOQcBdhUuUv1Z0lVgWWxwODkwHkxvppmJ49z9ncUXHOlHtb4ihdF
	 viFTjRCNmobG1NBw14Vz3xH84nQhXa3y4NkpRPF4hhy3OmdWY5VaCFs7yBBip4EbboTlY
	 kcxnks/Y+xjwNPiGhwjVZK6AsOYrRn5+rmDjVxJHaJId3a78UvrAn1IMkqwCix1o8AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461689;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZN0WWIxze930xoTIuSKPpq+3dd6PQagELHpZ1HQTEqM=;
	b=gnWSvpIUSR+/di1nKOgcV+OQz01EGenmWFojOkQFrmMwBG2+1bAtpbfnHMCDor98M3gH
	 A48gUA/+PvvgQCrxWaNSanu1UvOFlkKoJJ4XpLW0qDTI/ctLdBxco9+McHJlnUkgpm5n5
	 JaKeW3LBJ3Ps8zYMlC4+fDE6A5e5HPGjCiQ4nMeKaXRWBo667l8KxL+6vcnJaPAzd0irP
	 AXEAkwRlZKt2M+tHwDEu7JGVi4LjLFTN2UmiYONpdqXL5RTM/qCq/mA0/wE+qD21lERiX
	 +B30EVDfwkDJcc/cWDpgp5KrsQhojWrD8DWJlbflk2Z2G4Hz9qKtlM90OlmJIIDsrMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fCRL/Ep1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CC346606A31D;
	Wed, 16 Dec 2026 22:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCRL/Ep1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DD4CE1F00936;
	Wed, 16 Dec 2026 22:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461689;
	bh=ZN0WWIxze930xoTIuSKPpq+3dd6PQagELHpZ1HQTEqM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fCRL/Ep1wgnQalMgg7TvNB40KBuDm5ukFxxc0aqsqeEoAfQKbxRhErwIHoTRg0M39
	 esjqbyKt8zwZv66yluwDooO/z/fM+L2bpGbG1f1Q7jZ8VGKF/kXdam41GHkNwRXOM0
	 0BXhvAnBj5gJd+tQ8gvoISmlYGeAjl9uKxTEpWxAbvjQ6TFVLkW9KSIR8aSS9UOK/t
	 hggbxJuzMkgrJ1J9gG6UZ7yavRDGWCuhDpRaE0VQXT4/yK2Muc96Hp9goN3A4NXxSh
	 SmhqQXxBBCWMGoSfEHANVFP7XqTNCkwTmFi/a0WwOzJCzFv3pa61+goMJZQsVSJtSc
	 lvx1iFnXkJPaQ==
Date: Thu, 17 Dec 2026 00:54:46 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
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
Subject: Re: [PATCH v3 31/37] KEYS: trusted: Size payloads for larger TPMKey
 policies
Message-ID: <ayMWtu_RUF4pl5YG@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-32-jarkko@kernel.org>
 <sashiko-outbox-274067@kernel.org>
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
In-Reply-To: <sashiko-outbox-274067@kernel.org>

On Wed, Dec 16, 2026 at 09:57:32PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> This isn't a bug, but the Cleanup API convention is to define and initialize
> __free() variables in a single statement rather than declaring them as NULL
> at the top of the function.  Using struct_size_t(struct trusted_key_payload,
> blob, blob_size) in key_payload_reserve() allows declaring and allocating p
> together at the kzalloc_flex() call, matching data in trusted_set_payload().

diff --git a/security/keys/trusted-keys/trusted_core.c b/security/keys/trusted-keys/trusted_core.c
index 2e4c6fc3b1b2..fe5af1e414d2 100644
--- a/security/keys/trusted-keys/trusted_core.c
+++ b/security/keys/trusted-keys/trusted_core.c
@@ -94,7 +94,6 @@ static int datablob_parse(char **datablob, struct key *key,
                          struct trusted_key_payload **payload)
 {
        substring_t args[MAX_OPT_ARGS];
-       struct trusted_key_payload *p __free(kfree_sensitive) = NULL;
        unsigned int key_len = 0, blob_len = 0;
        unsigned int blob_size;
        int key_cmd, ret;
@@ -135,11 +134,13 @@ static int datablob_parse(char **datablob, struct key *key,

        blob_size = old ? old->blob_size : max(blob_len, MAX_BLOB_SIZE);
        if (!old) {
-               ret = key_payload_reserve(key, struct_size(p, blob, blob_size));
+               ret = key_payload_reserve(key, struct_size_t(struct trusted_key_payload,
+                                                            blob, blob_size));
                if (ret)
                        return ret;
        }
-       p = kzalloc_flex(*p, blob, blob_size);
+       struct trusted_key_payload *p __free(kfree_sensitive) =
+               kzalloc_flex(*p, blob, blob_size);
        if (!p)
                return -ENOMEM;

Br, Jarkko
