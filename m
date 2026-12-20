Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734381;
	b=QrJOl9ct6M6bQ4z7Jefs2DUzXYO9uCgCUX2QmYtKXCTGjjia/9IarvY7qZWiFldQ41Aa
	 pyTUk9oitIsqPO/TstyXP5KRFqZWRzDeGKQDELi+Gz/9KmuNZYTIIFGb0fu0mosxhXYF+
	 zyaCkIDqJwQEM/FNePYU0ghcmSm4gIySlb3VV3glwZCh/uWoqxRV8RSnxmIc8xN1sNKrv
	 uBIvjSnus/Bgdwc/uMtTWWuwEiMVBiJS580/ikmPbterWJw5p97DuykhUstfF9nPWMrDP
	 1t8ZbBojH9lAa8oR1BnUlTEx0z54NLNdV8nkhgBMM7rnSUUu0ruEciq2Tc9NZCp5b3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kimBFdqwVUtnNdu0qNmX0pSLi5igEQ+QuiY8XLuWh4k=;
	b=1ORfTx7buSSk4aIo1wXj41ArXHmtNhMlU/keCH+BH1JmSuUKqOzGA9pZNktfYIo5tj4Z
	 kfVW304oJVVCLDCq/uEE/hOKpy3G4v+S/i0FqK9ncYQaRKrllGqFfM7VrxmMA7gi7aJN+
	 nZUk0s2EhT6WcJrWyYn8TN+MJL6Sbbn69Vh6JhNPFA4PavCgbrL4nuRH3ZvDq11Uyg1bN
	 Gu/Ag1GbWHEltqeKeZb9XjS86JAads836/yJY4K/iGIyCqj+BjI1ZWKvkWnU7gdVsUEK8
	 0eBZoafVGg3oPVRSdfA7Us8wHYzImYoQRFIoQVvtaRhSjF4l57CIsSr1ASPyD20l/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/UdWFJh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BAD8E60A260F;
	Sun, 20 Dec 2026 02:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/UdWFJh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 182AC1F008B5;
	Sun, 20 Dec 2026 02:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734381;
	bh=kimBFdqwVUtnNdu0qNmX0pSLi5igEQ+QuiY8XLuWh4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n/UdWFJhZdVbMdF7EwIbD51JG5ZqE6ojZ4V7t2YFc1Z4fAfSnbM/gIwK+x2nMPpuh
	 mZZ72YgGyglhHDanr5mEvY1Gs8glOxTx6Ip9i/OJyF/mRl4jqAspRpNnE2+Tv88w+i
	 l/cRIwdbZ8/xThwHM++IokXPxjTOWqI6gKFP8LBx310RB73dvOS4YEwwzxESbVgsTg
	 qzOfggBA5XipSvm1kvux9gWYC7g6wiVurPVV9dL2vdeHNZObwwqDRC0EyrmPkKIVCa
	 aq6ql4BV1uNBSmGwswRizvYKq2IjSFCLVi9UMXko717xwl37kYiZ0rgfVIRXhjh6eM
	 sWaygv6NDrFLA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v2 25/25] MAINTAINERS: Add an entry for the TCG headers
Date: Sun, 20 Dec 2026 04:37:48 +0200
Message-ID: <20261220023749.2382873-26-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The TCG algorithm identifiers and hash helpers are shared by the TPM
driver and trusted keys. List Jarkko Sakkinen, Jason Gunthorpe and James
Bottomley as maintainers and keep the headers in the linux-tpmdd tree.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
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

