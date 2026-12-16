Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454953;
	b=W9ETdzXjRLCXsij+CSb34MdUbfyrWQYm+f7Qjgzy/RoJ2u+FKMds2rufFygQU4lVs5LQ
	 L6biX7c5vo4K4kDZxS2kIwA592Ja01Qa47DrNykQCG5OWrFj/Q2jnknn/GkPo3uRmIIf/
	 N9uDKMSv82+KzGmom2pPcjg5WVDc3WRvOvvZHKKpLssClwd+MtsCJKiJKr3NZipUn3DyZ
	 UZmEAwTyLPiCRqrEwdonZjEukHtJJInUJl3rmzw8y9D34YNOMtQDGbk9qdMz2Sgj3c7SP
	 IWVrbVKmKPzTZPDSkUqVrYM2LR2f+cPdnXbY0CVFQfXytpCa6QJg/fYuH+/oyVIwt3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cdaFd+edsJPYOL1177AJkudWY7F6aHl+cQXkKIkWXN4=;
	b=AAd9o8jw4rJ2dGQFItzw5elZ785t8rTkeG9djlF1O4zWyXWqoNmalBVuez6aW9J4D9Of
	 hGor9Ny6Q8RJOB+V8QPohzEaGq5Te5+O4xsiYYeQ+UKuDy1ovVZY2LI91+lbB5UYxPEx5
	 la0yC8q8cgE/9JFpeJ+v1+F1Rq/ixbc90lqukTD1mIf4G/hDDjUyC5UUoG8sEf6XmVv8s
	 9ntnYjxy5rro3xITbU5C6hJLYosgRKyu2Ge+5VbZ6ccU0AM34o+WvB6RRRf32L1FoyK2p
	 y5dKHNfFYs3T/lMF0l38zyQsjKP9U4a0Rj42AuP9Z/czDd8UMODeUKqd1x4jotY17+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGvLnDsS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 90040606D9F9;
	Wed, 16 Dec 2026 21:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGvLnDsS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7A7DA1F01562;
	Wed, 16 Dec 2026 21:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454953;
	bh=cdaFd+edsJPYOL1177AJkudWY7F6aHl+cQXkKIkWXN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YGvLnDsSYq/0cbG1KK8OasATVGQxYiqXHsVNdZkOTfqKiUCglTz8br/QM9MBSN19/
	 +IaYmxzhrRdoL88brHuDt809d6h06nNQHLwLiGmfz55bj4c4dSXn5FgyQFpcTc+c66
	 eo8oMkyIQMfNX1AR9ydhLOl+bO/75nwu4tFKf8YNKJv0Kql2b0fI/x/qyE4huU3OzQ
	 1Cr0lsh9L5KiBhC/XYWmRnfk3grH9rY69oF2foqbjqY3+afIjvFKPAIgXA76fi8oUk
	 Am7HnPF212JaVPUQiXmh0xUvUbe/HNuo/Vfj1e0wWZ31zMMy2jczpCDXcp3rf3E4Rc
	 uqHldSxb+nIBA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v3 19/37] MAINTAINERS: Add an entry for the TCG headers
Date: Wed, 16 Dec 2026 23:00:53 +0200
Message-ID: <20261216210111.2704474-20-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216210111.2704474-1-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The TCG algorithm identifiers and hash helpers are shared by the TPM
driver and trusted keys. List Jarkko Sakkinen, Jason Gunthorpe and James
Bottomley as maintainers and keep the headers in the linux-tpmdd tree.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f0a130a7472e..0f9839802ae1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27853,6 +27853,16 @@ L:	linux-media@vger.kernel.org
 S:	Odd Fixes
 F:	drivers/media/dvb-frontends/tc90522*
 
+TCG ALGORITHM IDENTIFIERS AND HASH HELPERS
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+M:	Jason Gunthorpe <jgg@ziepe.ca>
+M:	James Bottomley <James.Bottomley@HansenPartnership.com>
+L:	linux-integrity@vger.kernel.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
+F:	include/linux/tcg.h
+F:	include/linux/tcg_hash.h
+
 TCP LOW PRIORITY MODULE
 M:	"Wong Hoi Sing, Edison" <hswong3i@gmail.com>
 M:	"Hung Hing Lun, Mike" <hlhung3i@gmail.com>
@@ -28941,8 +28951,6 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
-F:	include/linux/tcg.h
-F:	include/linux/tcg_hash.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
-- 
2.47.3

