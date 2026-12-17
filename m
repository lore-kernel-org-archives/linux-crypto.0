Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523027;
	b=b39u+/xZcjgI0Bap2Gpu12fS2Zf6edZ5T4yH8j43P81NYqwcty+HEMb60A7sQIFzYPLW
	 fgUfR0hp7aMvzNCJ/r/dpiWqzFC3FTH92MODsETY+IRK1cLPQV3tJnZ/ZOEGMn+BZyPTW
	 ilJjjsB07j7ln4R8efQ4NP6fk01ZQ196JjSduUIizGihSR8O0DZT/VH7nxCLz5DzLxeGR
	 vYwXepckgE9ULA9Kk2ATwy8rgYPxm1Aoqi6nWmc51KXmeI5SjrlEbycAhQLpseur6BL9O
	 WXkP+QdcOZx5ecwVGbFO1zu7q9hG4tkuOMpRiprkCaK/NmNtv3r/53xWMgs9DmJO3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523027;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1QGk2UHDIMo1kP+t1WqFoWVY3OUh3KjocN4fPcxhz2U=;
	b=MK+RoIVoGyZ7bT03cFcC3oNF+CNVbfkCv30tEk1HMnNNQOcQGdSDCl2JqDpuE3mkbDRu
	 dn8ZgIFGhpsprGaDRAe+NgQTB33p9NcbTUKChSNi2Iz0OvqJDcLN0+PHrS5RYMY+kfe3e
	 YWrmricdvWelD/SgJ8tLJCO/DPvIwM6u52KCW22YsjgwfH3qgBvdW0NjLWkieRDmxZSea
	 X9Xza/GubvHxhFadxwu+nR2zO945bo7LP3wSot2ECg7i7K4GMghZAl6n7Rm/w2BUWi6oB
	 uLWoHEanu7OaaIrGPrrbtF3s5q8B+Pe2+btGv2liygtmI/BwdpGrE9bLiOZS8erookA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=A9YaaNd1;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10AF2606A31D;
	Thu, 17 Dec 2026 15:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10AF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=A9YaaNd1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1Q
	Gk2UHDIMo1kP+t1WqFoWVY3OUh3KjocN4fPcxhz2U=; b=A9YaaNd1+/r4WEcofr
	ICPG5X0D1UtvdL80l6x8Z11m+OO6kfEuy7C5M37u2fLzxK/X2IxbrA0z9TDCBiMZ
	fJCLbAKJkOGSAWOKfPmFOsTfOxphknTamq+KPahAcmqLSktUmOMd+lBh4chrx7la
	qCgWShqSSdP3e859Bl/BZ1+Lw=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3_7InBiRrixVnMQ--.47551S2;
	Thu, 17 Dec 2026 23:56:30 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: marvell/octeontx - check array bounds before writing in ucode_load_store()
Date: Thu, 17 Dec 2026 23:56:11 +0800
Message-ID: <20261217155612.552680-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayO9T3ByVhM4FGp0@gondor.apana.org.au>
References: <ayO9T3ByVhM4FGp0@gondor.apana.org.au>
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
X-CM-TRANSID:QCgvCgD3_7InBiRrixVnMQ--.47551S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWrWxJrW7ZrWrtry5GF13CFg_yoW5Cr1rpa
	n3AayUCF18XF9IkrW5CrWUCr15Xwnrtay3Gr4kKF1IyFnrtwn7WrW2y34IgFWUGrWkuw1a
	vFW5JFy09wn8ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j_DGOUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BBxBWskBjAVbwAA3f

ucode_load_store() declares engs[] and ucode_filename[] on the stack
with OTX_CPT_MAX_ETYPES_PER_GRP (1) entry each. The "se:" and "ae:"
branches only check has_se/has_ae before writing engs[grp_idx], so an
input specifying both engine types writes past engs[] before the
post-loop check runs. Likewise, the filename branch checks
"ucode_idx > 1", allowing a second filename to write past
ucode_filename[].

Guard grp_idx (preserving the existing overflow error message) and
ucode_idx against OTX_CPT_MAX_ETYPES_PER_GRP before indexing either
stack array, and remove the now-unreachable post-loop checks.

Found by LLM-assisted static analysis.
Compile-tested on x86_64; not tested on real hardware.

Fixes: d9110b0b01ff ("crypto: marvell - add support for OCTEON TX CPT engine")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
v1 -> v2:
- Preserve the "Error max 2 engine types can be attached" error message
  when grp_idx reaches OTX_CPT_MAX_ETYPES_PER_GRP (Herbert Xu).

v1: https://lore.kernel.org/r/20261212105427.82898-1-junlin_0118@163.com
 .../crypto/marvell/octeontx/otx_cptpf_ucode.c  | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
index c66cd3229..ab465c729 100644
--- a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
+++ b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
@@ -1353,6 +1353,10 @@ static ssize_t ucode_load_store(struct device *dev,
 		} else if (!strncasecmp(val, "se", 2) && strchr(val, ':')) {
 			if (has_se || ucode_idx)
 				goto err_print;
+			if (grp_idx >= OTX_CPT_MAX_ETYPES_PER_GRP) {
+				err_msg = "Error max 2 engine types can be attached";
+				goto err_print;
+			}
 			tmp = strim(strsep(&val, ":"));
 			if (!val)
 				goto err_print;
@@ -1365,6 +1369,10 @@ static ssize_t ucode_load_store(struct device *dev,
 		} else if (!strncasecmp(val, "ae", 2) && strchr(val, ':')) {
 			if (has_ae || ucode_idx)
 				goto err_print;
+			if (grp_idx >= OTX_CPT_MAX_ETYPES_PER_GRP) {
+				err_msg = "Error max 2 engine types can be attached";
+				goto err_print;
+			}
 			tmp = strim(strsep(&val, ":"));
 			if (!val)
 				goto err_print;
@@ -1375,7 +1383,7 @@ static ssize_t ucode_load_store(struct device *dev,
 			engs[grp_idx++].type = OTX_CPT_AE_TYPES;
 			has_ae = true;
 		} else {
-			if (ucode_idx > 1)
+			if (ucode_idx >= OTX_CPT_MAX_ETYPES_PER_GRP)
 				goto err_print;
 			if (!strlen(val))
 				goto err_print;
@@ -1390,14 +1398,6 @@ static ssize_t ucode_load_store(struct device *dev,
 		if (!(grp_idx && ucode_idx))
 			goto err_print;
 
-		if (ucode_idx > 1 && grp_idx < 2)
-			goto err_print;
-
-		if (grp_idx > OTX_CPT_MAX_ETYPES_PER_GRP) {
-			err_msg = "Error max 2 engine types can be attached";
-			goto err_print;
-		}
-
 	} else {
 		if (del_grp_idx < 0 ||
 		    del_grp_idx >= OTX_CPT_MAX_ENGINE_GROUPS) {

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

